import Foundation
import StorylyCore
import StorylyCoreInternal

/// Carries the price format requests of the native SDK to the app's JS `priceFormatter`.
///
/// The SDK asks for a formatted price synchronously, while JS runs on its own thread. A
/// request is sent to JS as an event and the calling thread waits for the answer JS gives
/// through `resolvePriceFormat`.
@objc(SPPriceFormatterBridge) public class SPPriceFormatterBridge: NSObject {
    @objc public static let shared = SPPriceFormatterBridge()

    /// Sends a request to JS. Returns false when JS cannot receive it.
    @objc public var sendRequest: ((String) -> Bool)?

    /// How long a request waits for JS before the default format is used.
    private static let timeout: TimeInterval = 0.25
    /// After a timeout, requests are not sent for this long so that a busy JS thread does
    /// not stall the calling thread once per price.
    private static let cooldown: TimeInterval = 1

    private final class Pending {
        let semaphore = DispatchSemaphore(value: 0)
        var handled = false
        var value: String?
    }

    enum Result {
        /// JS could not answer; the default format is to be used.
        case unavailable
        /// The text the JS formatter returned; nil hides the price.
        case formatted(String?)
    }

    private let lock = NSLock()
    private var pending: [Int: Pending] = [:]
    private var lastRequestId = 0
    private var skipUntil: TimeInterval = 0

    private override init() {
        super.init()
    }

    func format(providerId: String, price: Double?, currency: String) -> Result {
        guard let sendRequest = sendRequest else { return .unavailable }

        let now = ProcessInfo.processInfo.systemUptime
        let request = Pending()
        lock.lock()
        if now < skipUntil {
            lock.unlock()
            return .unavailable
        }
        lastRequestId += 1
        let requestId = lastRequestId
        pending[requestId] = request
        lock.unlock()

        // The price travels as text so that it reaches JS digit for digit.
        var payload: [String: Any] = [
            "requestId": requestId,
            "providerId": providerId,
            "currency": currency,
        ]
        if let price = price, price.isFinite {
            payload["price"] = "\(price)"
        }

        guard let json = encodeToJson(payload), sendRequest(json) else {
            remove(requestId)
            return .unavailable
        }

        if request.semaphore.wait(timeout: .now() + Self.timeout) == .timedOut {
            lock.lock()
            let stillPending = pending.removeValue(forKey: requestId) != nil
            if stillPending { skipUntil = ProcessInfo.processInfo.systemUptime + Self.cooldown }
            lock.unlock()
            if stillPending { return .unavailable }
            // Answered right at the deadline: wait for the values to be written.
            request.semaphore.wait()
        }
        return request.handled ? .formatted(request.value) : .unavailable
    }

    /// Called by JS with the answer to a request. `handled` is false when JS has no
    /// formatter for the provider.
    @objc public func resolve(requestId: Int, handled: Bool, value: String?) -> Bool {
        guard let request = remove(requestId) else { return false }
        request.handled = handled
        request.value = value
        request.semaphore.signal()
        return true
    }

    /// Releases every waiting request; they fall back to the default format.
    @objc public func releaseAll() {
        lock.lock()
        let requests = pending.values
        pending.removeAll()
        lock.unlock()
        requests.forEach { $0.semaphore.signal() }
    }

    @discardableResult
    private func remove(_ requestId: Int) -> Pending? {
        lock.lock()
        defer { lock.unlock() }
        return pending.removeValue(forKey: requestId)
    }
}

/// Price formatter backed by the `priceFormatter` the app set on its JS `STRProductConfig`.
/// Falls back to the SDK's default formatting whenever JS cannot answer.
final class SPJSPriceFormatter: NSObject, STRPriceFormatter {
    private let providerId: String
    private let fallback = DefaultPriceFormatter()

    init(providerId: String) {
        self.providerId = providerId
        super.init()
    }

    /// The SDK stores some prices as Float. Widening one directly turns 19.99 into
    /// 19.989999771118164, so go through Float's description, the shortest text that
    /// round-trips.
    private static func doubleValue(of number: NSNumber) -> Double {
        guard String(cString: number.objCType) == "f" else { return number.doubleValue }
        return Double("\(number.floatValue)") ?? number.doubleValue
    }

    func format(price: NSNumber?, currency: String) -> String? {
        let value = price.map { Self.doubleValue(of: $0) }
        switch SPPriceFormatterBridge.shared.format(providerId: providerId, price: value, currency: currency) {
        case .formatted(let text):
            return text
        case .unavailable:
            return fallback.format(price: price, currency: currency)
        }
    }
}

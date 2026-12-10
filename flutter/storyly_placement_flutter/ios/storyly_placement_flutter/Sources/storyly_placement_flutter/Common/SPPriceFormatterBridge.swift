import Foundation
import StorylyCore
import StorylyCoreInternal

/// C signature of the Dart callback: returns a malloc'ed UTF-8 string, or NULL when the
/// formatter returned null.
public typealias SPPriceFormatCallback = @convention(c) (
    _ providerId: UnsafePointer<CChar>?,
    _ price: Double,
    _ hasPrice: Int32,
    _ currency: UnsafePointer<CChar>?
) -> UnsafeMutablePointer<CChar>?

private var spPriceFormatCallback: SPPriceFormatCallback?
private var spPriceFormatThread: pthread_t?

/// Called from Dart through `dart:ffi`. The callback is only used on the thread that
/// registered it, because a Dart isolate-local callback must run on its isolate's thread.
@_cdecl("sp_register_price_formatter")
public func spRegisterPriceFormatter(_ callback: SPPriceFormatCallback?) {
    spPriceFormatThread = pthread_self()
    spPriceFormatCallback = callback
}

/// Price formatter backed by the `priceFormatter` the app set on its Dart `STRProductConfig`.
/// Falls back to the SDK's default formatting whenever Dart cannot be called synchronously.
final class SPDartPriceFormatter: NSObject, STRPriceFormatter {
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
        guard let callback = spPriceFormatCallback,
              let thread = spPriceFormatThread,
              pthread_equal(thread, pthread_self()) != 0 else {
            return fallback.format(price: price, currency: currency)
        }
        let value = price.map { Self.doubleValue(of: $0) } ?? 0
        let result = providerId.withCString { providerPointer in
            currency.withCString { currencyPointer in
                callback(providerPointer, value, price != nil ? 1 : 0, currencyPointer)
            }
        }
        guard let result = result else { return nil }
        defer { free(result) }
        return String(cString: result)
    }
}

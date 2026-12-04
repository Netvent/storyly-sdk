import Foundation

@objc public enum SPPlacementProviderEventType: Int {
    case onLoad = 0
    case onLoadFail = 1
    case onHydration = 2
    
    public var eventName: String {
        switch self {
        case .onLoad:
            return "onLoad"
        case .onLoadFail:
            return "onLoadFail"
        case .onHydration:
            return "onHydration"
        }
    }
  
    static var allCases: [SPPlacementProviderEventType] = [.onLoad, .onLoadFail, .onHydration]
}


import Foundation

@objc public enum SPPlacementEventType: Int {
  case onWidgetReady = 0
  case onFail = 1
  case onVisibilityChange = 2
  case onEvent = 3
  case onActionClicked = 4
  case onProductEvent = 5
  case onUpdateCart = 6
  case onUpdateWishlist = 7
  
  public var eventName: String {
    switch self {
    case .onWidgetReady:
      return "onWidgetReady"
    case .onFail:
      return "onFail"
    case .onVisibilityChange:
      return "onVisibilityChange"
    case .onEvent:
      return "onEvent"
    case .onActionClicked:
      return "onActionClicked"
    case .onProductEvent:
      return "onProductEvent"
    case .onUpdateCart:
      return "onUpdateCart"
    case .onUpdateWishlist:
      return "onUpdateWishlist"
    }
  }
  
  static var allCases: [SPPlacementEventType] {
    return [.onWidgetReady, .onFail, .onVisibilityChange, .onEvent, .onActionClicked, .onProductEvent, .onUpdateCart, .onUpdateWishlist]
  }
}


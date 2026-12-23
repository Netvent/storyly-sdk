@import StorylyPlacementReactNativeSwift;

__attribute__((unused)) static void SPSwiftInterfacePin(void)
{
    SPPlacementEventType placementEvent = SPPlacementEventTypeOnUpdateWishlist;
    SPPlacementProviderEventType providerEvent = SPPlacementProviderEventTypeOnHydration;
    (void)[SPEventMapper mapProviderEvent:providerEvent];
    (void)[SPEventMapper mapPlacementEvent:placementEvent];
    (void)[SPEventMapper allPlacementEvents];
    (void)[SPEventMapper allProviderEvents];
    [SPLogManager setLogLevel:@""];
    [SPAnalyticsManager.shared initializeWithConfigJson:@""];
    [SPAnalyticsManager.shared trackWithEventJson:@""];
    SPPlacementProviderWrapper *wrapper = [SPPlacementProviderManager.shared createProviderWithId:@""];
    wrapper = [SPPlacementProviderManager.shared getProviderWithId:@""];
    [SPPlacementProviderManager.shared destroyProviderWithId:@""];
    (void)wrapper.id;
    wrapper.sendEvent = ^(NSString *providerId, SPPlacementProviderEventType eventType, NSString *payload) {};
    [wrapper configureWithConfigJson:@""];
    [wrapper hydrateProductsWithProductsJson:@""];
    [wrapper hydrateWishlistWithProductsJson:@""];
    SPPriceFormatterBridge.shared.sendRequest = ^BOOL(NSString *request) { return NO; };
    (void)[SPPriceFormatterBridge.shared resolveWithRequestId:0 handled:NO value:nil];
    [SPPriceFormatterBridge.shared releaseAll];
    SPStorylyPlacementView *view = [[SPStorylyPlacementView alloc] initWithFrame:CGRectZero];
    view.dispatchEvent = ^(SPPlacementEventType eventType, NSString *_Nullable payload) {};
    [view configureWithProviderId:@""];
    [view callWidgetWithId:@"" method:@"" raw:nil];
    [view approveCartChangeWithResponseId:@"" raw:nil];
    [view rejectCartChangeWithResponseId:@"" raw:nil];
    [view approveWishlistChangeWithResponseId:@"" raw:nil];
    [view rejectWishlistChangeWithResponseId:@"" raw:nil];
}

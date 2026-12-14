#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, SPPlacementEventType) {
    SPPlacementEventTypeOnWidgetReady = 0,
    SPPlacementEventTypeOnFail = 1,
    SPPlacementEventTypeOnVisibilityChange = 2,
    SPPlacementEventTypeOnEvent = 3,
    SPPlacementEventTypeOnActionClicked = 4,
    SPPlacementEventTypeOnProductEvent = 5,
    SPPlacementEventTypeOnUpdateCart = 6,
    SPPlacementEventTypeOnUpdateWishlist = 7,
};

typedef NS_ENUM(NSInteger, SPPlacementProviderEventType) {
    SPPlacementProviderEventTypeOnLoad = 0,
    SPPlacementProviderEventTypeOnLoadFail = 1,
    SPPlacementProviderEventTypeOnHydration = 2,
};

@interface SPEventMapper : NSObject
+ (NSString *)mapProviderEvent:(SPPlacementProviderEventType)event;
+ (NSString *)mapPlacementEvent:(SPPlacementEventType)event;
+ (NSArray<NSString *> *)allPlacementEvents;
+ (NSArray<NSString *> *)allProviderEvents;
@end

@interface SPLogManager : NSObject
+ (void)setLogLevel:(NSString *)level;
@end

@interface SPAnalyticsManager : NSObject
@property (class, nonatomic, readonly, strong) SPAnalyticsManager *shared;
- (void)initializeWithConfigJson:(NSString *)configJson;
- (void)trackWithEventJson:(NSString *)eventJson;
@end

@interface SPPriceFormatterBridge : NSObject
@property (class, nonatomic, readonly, strong) SPPriceFormatterBridge *shared;
@property (nonatomic, copy, nullable) BOOL (^sendRequest)(NSString *);
- (BOOL)resolveWithRequestId:(NSInteger)requestId handled:(BOOL)handled value:(NSString * _Nullable)value;
- (void)releaseAll;
@end

@interface SPPlacementProviderWrapper : NSObject
@property (nonatomic, readonly, copy) NSString *id;
@property (nonatomic, copy, nullable) void (^sendEvent)(NSString *, SPPlacementProviderEventType, NSString *);
- (void)configureWithConfigJson:(NSString *)configJson;
- (void)hydrateProductsWithProductsJson:(NSString *)productsJson;
- (void)hydrateWishlistWithProductsJson:(NSString *)productsJson;
@end

@interface SPPlacementProviderManager : NSObject
@property (class, nonatomic, readonly, strong) SPPlacementProviderManager *shared;
- (SPPlacementProviderWrapper *)createProviderWithId:(NSString *)id;
- (nullable SPPlacementProviderWrapper *)getProviderWithId:(NSString *)id;
- (void)destroyProviderWithId:(NSString *)id;
@end

@interface SPStorylyPlacementView : UIView
@property (nonatomic, copy, nullable) void (^dispatchEvent)(SPPlacementEventType, NSString * _Nullable);
- (void)configureWithProviderId:(NSString *)providerId;
- (void)callWidgetWithId:(NSString *)id method:(NSString *)method raw:(NSString * _Nullable)raw;
- (void)approveCartChangeWithResponseId:(NSString *)responseId raw:(NSString * _Nullable)raw;
- (void)rejectCartChangeWithResponseId:(NSString *)responseId raw:(NSString * _Nullable)raw;
- (void)approveWishlistChangeWithResponseId:(NSString *)responseId raw:(NSString * _Nullable)raw;
- (void)rejectWishlistChangeWithResponseId:(NSString *)responseId raw:(NSString * _Nullable)raw;
@end

NS_ASSUME_NONNULL_END

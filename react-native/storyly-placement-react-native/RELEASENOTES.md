# Release Notes
### 1.21.0 (30.12.2026)
* added privacy mode support in placement config
* added tablet support for horizontal story bar and video feed widgets
* added fit sizing support with position and background color for media in canvas widget
* added custom font support for button, swipe up, product tag, product card and product catalog interactive components
* added text color support for swipe up interactive component
* added group information to bar impression events in story bar and video feed widgets
* improved product requests with response caching
* fixed custom price formatter being overwritten by the default one
* fixed autoplay issue when progress indicator is disabled in banner widget
* fixed missing first bar impression event in story bar and video feed widgets on ios platform
* fixed a crash on long-running loop in banner widget on ios platform
* fixed wrong slide selection after swipe for RTL carousels in banner widget on ios platform
* fixed video visibility issue before playback in canvas widget on ios platform
* fixed slide transition issue for carousels with spacing in banner widget on android platform
* fixed autoplay issue for RTL carousels in banner widget on android platform
* fixed black background behind the presenter on devices with display cutout in story bar and video feed widgets on android platform
* fixed late loaded interactive components appearing on the wrong story in story bar and video feed widgets on android platform
* fixed loading indicator staying visible after skipping stories in story bar and video feed widgets on android platform
* improved font download and caching mechanism on android platform

### 1.20.1 (09.12.2026)
* IMPORTANT! 1.19.3 is the last version with cocoapods and legacy architecture support
* added swift package manager support on ios platform
* increased minimum supported react native version to 0.88
* increased minimum ios deployment target to 15.1 
* removed cocoapods support on ios platform
* removed legacy architecture support, new architecture is required
* improved sharing video stories to Instagram Stories in story bar widget
* improved sharing video feeds to Instagram Stories in video feed widget
* improved product card image to use the matched product's image in story bar widget
* improved product card image to use the matched product's image in video feed widget

### 1.19.3 (01.12.2026)
* improved reuse flow for widgets in case of specific config changes
* fixed color transparency of quiz interactive component options in story bar and video feed widgets
* fixed a rare crash in case of reinit while presenter in shown in story bar and video feed widgets on ios platform
* fixed an rtl misalignment issue in swipe card widget on ios platform

### 1.19.2 (24.11.2026)
* added reload method to placement data provider

### 1.19.1 (23.11.2026)
* added reuse mechanism for widgets in case of reinit
* fixed corner radius issue in canvas widget on ios platform
* fixed stale CTA issue when voiceover is enabled in story bar widget on ios platform

### 1.19.0 (17.11.2026)
* added AI content label support to stories and story group covers in story bar widget
* added video share to Instagram Stories in video feed widget
* added loop support as end of banner behavior in banner widget
* fixed story group border animation in story bar widget
* improved landscape/unfold views of vertical grid layout in video feed widget on ios platform
* fixed text alignment for RTL in banner widget on ios platform
* fixed button alignment issue in banner widget on ios platform
* fixed paddings for RTL in banner widget on android platform
* fixed sponsored label visibility in video feed widget on android platform

### 1.18.1 (09.11.2026)
* added sponsorship information for story groups ve video feeds

### 1.18.0 (30.10.2026)
* added accessibility support for banner widget
* added missing currency and order id fields for conversion tracking
* added order id to track method for conversion tracking
* added slide recovery on attach/detach in banner widget on android platform
* fixed a bug related to scrapped and detached views in video feed widget on android platform
* fixed counter text view animation for story bar and video feed widgets on android platform
* improved update data flow to prevent a possible race condition for widgets(except the story bar) on ios platform
* improved landscape/unfold views for video feed and story bar widgets on ios platform

### 1.17.1 (16.10.2026)
* added action click events on flow rule trigger
* improved open calls with retry mechanism
* improved safe area handling for iphone duo on ios platform
* fixed start call for off-screen banner widgets on ios platform
* improved attach/detach flow in banner widget on android platform

### 1.17.0 (09.10.2026)
* fixed price visibility for product card and product tag interactive components
* added iphone duo support on ios platform
* improved update data flow to prevent a possible race condition for story bar widget on ios platform

### 1.16.1 (02.10.2026)
* improved root view controller detection for story presentation on ios platform

### 1.16.0 (22.09.2026)
* added support for setting the log level
* improved widget event tracking based on widget visibility
* added play icon visibility support in canvas widget
* updated banner video impression delay
* added missing fields for widget analytics
* improved visibility check with window based intersection on ios platform

### 1.13.0 (07.08.2026)
* added fill button support in canvas widget
* fixed rating interactive component interaction bug in video feed widget on ios platform
* fixed rating interactive component interaction bug in story bar widget on ios platform
* fixed duplicate video cover issue in story bar widget on ios platform

### 1.12.0 (05.08.2026)
* renamed public structures to sync with native sdks, please refer to [technical documentation](https://docs.storyly.io/docs/reactnative-placement-initial-setup)
* fixed gradient view round corners in banner widget
* added Polish localization support
* added visibility support for navigation bar in video feed widget
* added title and description color support for swipe card widget
* added dark/light theme support in placement config
* added app session information for the placement widgets
* added quantity field for products in storyly analytics
* added session initialize event in storyly analytics 
* improved disclosure layout in banner widget
* improved progress bar time management in video feed widget
* improved progress bar time management in story bar widget
* improved video group cover structure in story bar widget
* fixed an issue related to restore data in canvas widget on android platform
* fixed navigation bar functionality for image carousel in video feed widget on ios platform

### 1.10.0 (26.05.2026)
* added design settings for story bar widget
* improved reset flow for banner and canvas widget on android platform
* improved start flow of timed interactives for story bar widget on ios platform

### 1.9.0 (18.05.2026)
* added carousel support for banner widget
* added internal scroll axis information for widgets
* added max lines for title in canvas widget on android platform
* fixed proguard rules for storyly analytics package on android platform
* updated SDWebImage dependency to version 5.21.7 on ios platform
* fixed a video playback bug for video feed covers on ios platform

### 1.7.1 (14.04.2026)
* added design settings for video feed widget
* added visibility support for cart button in swipe card widget
* added canvas to story bar presenter flow
* added canvas to video feed presenter flow
* added support for google fonts for banner widget buttons
* added media ratio logic for canvas widget
* added horizontal and vertical paddings for canvas widget
* added onVisibilityChange callback
* added pause/resume/open functions to STRWidgetController
* added design settings for video feed widget
* added visibility support for cart button in swipe card widget
* added canvas to story bar presenter flow
* added canvas to video feed presenter flow
* improved reset logic of canvas widget
* improved pause/resume flow story bar widget
* improved pause/resume flow video feed widget
* improved corner radius logic for buttons in banner widget
* improved corner radius logic for media in canvas widget
* improved data queue manager
* improved click handling on banner widget
* improved gradients of product catalog interactive component for video feed widget
* renamed PlayMode to STRStoryBarPlayMode for story bar widget
* renamed VFPlayMode to STRVideoFeedPlayMode for video feed widget
* renamed StoryShowFailed to FeedShowFailed for video feed widget
* improved video cache directory for placement widgets on android platform
* fixed a video playback issue for canvas widget on android platform
* improved avplayers to prevent/allow device sleep on ios platform
* fixed static test mode parameter on ios platform
* fixed interactive component animation glitch on initial load of the video feed presenter on ios platform
* fixed interactive component animation glitch on initial load of the story bar presenter on ios platform
* improved video observers for story bar and video feed widgets on ios platform


### 1.4.0 (18.02.2026)
* added video support for banner widget
* added RTL layout direction support for banner widget
* updated default autoplay duration for banner widget
* fixed a visual bug for the first feed of video feed presenter on ios platform
* fixed a bug related to background color of swipe up interactive component on ios platform
* replaced storyly-exoplayer dependency with media3 for video playback on android platform
* fixed a bug related to product variant ordering in product detail sheet on android platform
* fixed inconsistent scrolling behavior for video feed presenter on android platform

### 1.3.2 (29.01.2026)
* removed cart integration
* removed development endpoints from codebase
* added dots as progress style for banner widget
* added new enumeration for product events
* fixed a bug related to dots progress when autoplay is enabled for banner widget
* fixed story resume upon go to cart button click in success sheet on android platform
* fixed a crash in case of empty data rendering for video feed widget on ios platform
* fixed a resume issue of banner slides when story/video feed presenter is dismissed from a flow on ios platform
* fixed wishlist functionality on ios platform
* changed onUpdateCart listener method signature
* changed hydrateWishlist method signature
* renamed PlacementDataProvider to STRPlacementDataProvider
* renamed STRProviderListener to STRDataProviderListener on android platform
* renamed STRProviderProductListener to STRDataProviderProductListener on android platform
* renamed STRProviderDelegate to STRDataProviderDelegate on ios platform
* renamed STRProviderProductDelegate to STRDataProviderDelegate ios android platform
* renamed ProductCartAdded, ProductCartAddFailed, CartButtonClicked to ProductAddToCartSuccess, ProductAddToCartFail, GoToCartButtonClicked respectively
* removed ProductAdded event
* removed price fields from STRCartItem
* removed product fallback configuration
* removed CardActionClicked product event for swipe card widget


### 1.2.1 (16.01.2026)
* added storyly placement sdk
* added storyly swipe card widget
* added storyly banner widget
* added storyly story bar widget
* added storyly video feed widget
* added storyly canvas widget

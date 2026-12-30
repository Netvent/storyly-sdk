# Release Notes
### 1.21.0 (30.12.2026)
* added privacy mode support in placement config
* added tablet support for horizontal story bar and video feed widgets
* added fit sizing support with position and background color for media in canvas widget
* added custom font support for button, swipe up, product tag, product card and product catalog interactive components
* added text color support for swipe up interactive component
* added group information to bar impression events in story bar and video feed widgets
* improved product requests with response caching
* fixed missing first bar impression event in story bar and video feed widgets
* fixed custom price formatter being overwritten by the default one
* fixed autoplay issue when progress indicator is disabled in banner widget
* fixed a crash on long-running loop in banner widget
* fixed wrong slide selection after swipe for RTL carousels in banner widget
* fixed video visibility issue before playback in canvas widget

### 1.20.1 (03.12.2026)
* improved sharing video stories to Instagram Stories in story bar widget
* improved sharing video feeds to Instagram Stories in video feed widget
* improved product card image to use the matched product's image in story bar widget
* improved product card image to use the matched product's image in video feed widget

### 1.19.2 (30.11.2026)
* improved reuse flow for widgets in case of specific config changes
* fixed an rtl misalignment issue in swipe card widget
* fixed color transparency of quiz interactive component options in story bar and video feed widgets
* fixed a rare crash in case of reinit while presenter in shown in story bar and video feed widgets

### 1.19.1 (23.11.2026)
* added reuse mechanism for widgets in case of reinit
* fixed corner radius issue in canvas widget
* fixed stale CTA issue when voiceover is enabled in story bar widget

### 1.19.0 (16.11.2026)
* added AI content label support to stories and story group covers in story bar widget
* added video share to Instagram Stories in video feed widget
* added loop support as end of banner behavior in banner widget
* improved landscape/unfold views of vertical grid layout in video feed widget
* fixed text alignment for RTL in banner widget
* fixed button alignment issue in banner widget
* fixed story group border animation in story bar widget

### 1.18.1 (09.11.2026)
* added sponsorship information for story groups ve video feeds

### 1.18.0 (30.10.2026)
* added accessibility support for banner widget
* added missing currency and order id fields for conversion tracking
* added order id to track method for conversion tracking
* improved update data flow to prevent a possible race condition for widgets(except the story bar)

### 1.17.2 (22.10.2026)
* improved landscape/unfold views for video feed and story bar widgets

### 1.17.1 (16.10.2026)
* added action click events on flow rule trigger
* improved open calls with retry mechanism
* improved safe area handling for iphone duo
* fixed start call for off-screen banner widgets

### 1.17.0 (09.10.2026)
* fixed price visibility for product card and product tag interactive components
* improved update data flow to prevent a possible race condition for story bar widget
* added iphone duo support

### 1.16.0 (22.09.2026)
* improved visibility check with window based intersection
* improved widget event tracking based on widget visibility
* added play icon visibility support in canvas widget
* updated banner video impression delay
* added missing fields for widget analytics

### 1.13.0 (04.09.2026)
* added fill button support in canvas widget
* fixed rating interactive component interaction bug in video feed widget
* fixed duplicate video cover issue in story bar widget
* fixed rating interactive component interaction bug in story bar widget
  
### 1.12.0 (31.07.2026)
* added Polish localization support
* added visibility support for navigation bar in video feed widget
* fixed navigation bar functionality for image carousel in video feed widget
* improved disclosure layout in banner widget
  
### 1.11.1 (26.06.2026)
* fixed gradient view round corners in banner widget

### 1.11.0 (24.06.2026)
* added title and description color support for swipe card widget
* added dark/light theme support in placement config
* added app session information for the placement widgets
* added quantity field for products in storyly analytics
* added session initialize event in storyly analytics 
* improved progress bar time management in video feed widget
* improved progress bar time management in story bar widget
* improved video group cover structure in story bar widget
  
### 1.10.0 (26.05.2026)
* added design settings for story bar widget
* improved start flow of timed interactives for story bar widget
  
### 1.9.0 (15.05.2026)
* added carousel support for banner widget
* fixed a bug related to story bar widget bounds size
* updated SDWebImage dependency to version 5.21.7

### 1.8.0 (05.05.2026)
* added retail media integration
* added internal scroll axis information for widgets
  
### 1.7.2 (22.04.2026)
* fixed a video playback bug for video feed covers
  
### 1.7.1 (14.04.2026)
* fixed close button visibility for video feed widget
* fixed impression/like icon layouts for video feed widget

### 1.7.0 (10.04.2026)
* added design settings for video feed widget
* added visibility support for cart button in swipe card widget
* added canvas to story bar presenter flow
* added canvas to video feed presenter flow
* improved reset logic of canvas widget
* improved avplayers to prevent/allow device sleep
* fixed static test mode parameter

### 1.6.0 (01.04.2026)
* improved pause/resume flow story bar widget
* improved pause/resume flow video feed widget
* improved corner radius logic for buttons in banner widget
* improved corner radius logic for media in canvas widget
* added support for google fonts for banner widget buttons
* added media ratio logic for canvas widget
* added horizontal and vertical paddings for canvas widget
  
### 1.5.0 (19.03.2026)
* added onVisibilityChange delegate method to STRDelegate
* added pause/resume/open functions to STRWidgetController
  
### 1.4.2 (12.03.2026)
* improved click handling on banner widget

### 1.4.1 (11.03.2026)
* improved data queue manager
* improved video observers for story bar and video feed widgets
* improved gradients of product catalog interactive component for video feed widget
* fixed interactive component animation glitch on initial load of the video feed presenter
* fixed interactive component animation glitch on initial load of the story bar presenter
* renamed PlayMode to STRStoryBarPlayMode for story bar widget
* renamed VFPlayMode to STRVideoFeedPlayMode for video feed widget
* renamed StoryShowFailed to FeedShowFailed for video feed widget
  
### 1.4.0 (16.02.2026)
* added video support for banner widget
* added RTL layout direction support for banner widget
* added widget controller extensions to simplify specific widget controller access
* updated default autoplay duration for banner widget
* fixed a visual bug for the first feed of video feed presenter
* fixed a bug related to background color of swipe up interactive component
  
### 1.3.1 (27.01.2026)
* fixed a bug related to dots progress when autoplay is enabled for banner widget
* fixed a crash in case of empty data rendering for video feed widget
* fixed a resume issue of banner slides when story/video feed presenter is dismissed from a flow
* removed internal cart integration logic from codebase
* removed development endpoints from codebase
  
### 1.3.0 (22.01.2026)
* added dots as progress style for banner widget
* added new enumeration for product events
* fixed wishlist functionality 
* changed onUpdateCart listener method signature
* changed hydrateWishlist method signature
* renamed PlacementDataProvider to STRPlacementDataProvider
* renamed STRProviderDelegate to STRDataProviderDelegate
* renamed STRProviderProductDelegate to STRDataProviderDelegate
* renamed ProductCartAdded, ProductCartAddFailed, CartButtonClicked to ProductAddToCartSuccess, ProductAddToCartFail, GoToCartButtonClicked respectively
* removed ProductAdded event
* removed price fields from STRCartItem
* removed cart integration
* removed product fallback configuration
* removed CardActionClicked product event for swipe card widget

### 1.2.1 (13.01.2026)
* fixed a bug related to video feed presenter layouting
* fixed memory leaks
* improved video feed tutorial view present logic

### 1.2.0 (07.01.2026)
* added storyly canvas widget
* added etag handling for Not Modified network responses
* improved style and size data structure for each widget
* improved story transition handling in case of layer fails for story bar widget
* improved widget scale logic
* fixed capitalization in German localization
* fixed a bug related banner to video feed flow

### 1.1.0 (03.12.2025)
* added play/pause/replay accesibility controls for stories
* fixed a bug related to swipe interactive component background color
  
### 1.0.0 (26.11.2025)
* added storyly analytics module
* added flow for banner to video feed
* added lowest price availability for eu regulations for product related interactive components
* added auto alignment for text component to align texts based on layout direction in StorylyConfig
* synchronized asset naming with android sdk
* removed pointer icon to increase price text area in product card interactive component
  
### 0.0.1 (15.10.2025)
* added storyly placement sdk
* added storyly swipe card widget
* added storyly banner widget
* added storyly story bar widget
* added storyly video feed widget

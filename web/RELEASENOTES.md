# Release Notes

### 1.21.0 (04.12.2026)

- added per-layer font support for Button, Swipe, Product Tag, Product Card and Product Catalog layers, CTA layers now use the font weight and style set on the layer
- added Quiz background color support, the answers area now uses the background color set in Storyly Studio
- fixed layers with a font that has no url overriding the widget font when that font is not available on the page
- fixed mobile/desktop detection of layers on wide screens, devices with a mobile user agent now get the mobile layout only on phone-sized viewports
- updated Quiz layer colors and borders in light and dark themes to match the Storyly Studio design

### 1.20.1 (20.11.2026)

- fixed bold and italic text disappearing in text blocks that use a custom font
- fixed box-animated text layers (e.g. Bounce) moving around their top-left corner instead of their center, so text animations now match the Storyly Studio preview
- fixed story not being marked as seen when navigated with the next arrow on desktop
- fixed story group ring rendering unevenly on Windows Chrome at fractional display scales and after browser zoom

### 1.20.0 (20.11.2026)

- improved Content-Security-Policy support, the SDK now works on pages that block inline style attributes and workers, and also accepts the nonce as cspNonce or from `<meta name="csp-nonce">`
- fixed texts falling back to the browser default font instead of a sans-serif font while the web font is unavailable

### 1.19.0 (16.11.2026)

- added AI label support in story bar and story header, aiLabel is also included in the load, storyViewed, nextStory and previousStory events

### 1.18.1 (12.11.2026)

- fixed product prices showing the ISO currency code instead of the currency symbol when the browser locale has no symbol for that currency

### 1.18.0 (02.11.2026)

- added CSP nonce support with the new nonce parameter, the SDK applies it to the style and script elements it creates on pages with a strict Content-Security-Policy
- fixed product prices in the product detail sheet being overridden by the layer's price texts
- fixed banner size calculation when the container height depends on the banner itself
- fixed accessibility warning caused by aria-hidden being set on focused story elements

### 1.17.0 (23.10.2026)

- added priceFormatter parameter to customize how product prices are displayed

### 1.16.0 (21.09.2026)

- added play icon visibility support in canvas widget
- added widget viewed and canvas item impression analytics events
- improved banner impression tracking with media-based view duration
- fixed first tap on pause not stopping story playback after switching to a new story group

### 1.15.0 (11.09.2026)

- added fill button support in canvas widget

### 1.14.1 (05.09.2026)

- fixed stories seen in banner to story flow

### 1.14.0 (03.09.2026)

- added loop behaviour to banner

### 1.13.2 (17.08.2026)

- fixed swipe card items rendering without product name and price.
- fixed the product bottom sheet not opening from interactive layers in story bar and video Feed.
- fixed banner buttons not opening their assigned story groups in the banner to story flow.

### 1.13.0 (07.08.2026)

- added networkConfig parameter to support configurable API/CDN
- fixed outer border color in safari

### 1.12.0 (31.07.2026)

- added visibility support for navigation bar in video feed widget
- improved disclosure layout in banner widget
- fixed multiple placement rendering

### 1.11.0 (24.06.2026)

- added title and description color support for swipe card widget
- added dark/light theme support in placement config

### 1.10.1 (04.06.2026)

- improved npm package with code-splitting and TypeScript type definitions, widgets are
  now lazy-loaded for a smaller initial bundle size

### 1.9.1 (01.06.2026)

- fixed swiper swiper security vulnerability issue

### 1.9.0 (26.05.2026)

- added story widget design settings

### 1.8.0 (15.05.2026)

- added carousel template to banner widget
- fixed storyCompleted callback data
- fixed energized layout covers overflow

### 1.7.2 (13.05.2026)

- fixed missing events in userEvents

### 1.7.1 (12.05.2026)

- fixed story bar cover sizing and scaling issue

### 1.7.0 (15.04.2026)

- added design settings for video feed widget
- added visibility support for cart button in swipe card widget
- added canvas to story bar presenter flow
- added canvas to video feed presenter flow

### 1.5.0 (31.03.2026)

- added separate horizontal and vertical padding support for canvas widget
- added dynamic tile border-radius calculation for canvas widget
- fixed stories widget not re-rendering when parent container resizes
- fixed share URL encoding issue causing malformed links

### 1.4.6 (06.03.2026)

- fixed storyly-placement container overflowing on sites with fixed-dimension or flex/grid parent elements
- fixed inconsistent card spacing in bar layout after story group reordering

### 1.4.3 (03.03.2026)

- fixed an issue where tapping on a story group was triggered while scrolling through the story bar on mobile
- fixed an issue where the product catalog disappeared after viewing a story
- fixed an issue where page scrolling remained locked after closing a story

### 1.4.1 (18.02.2026)

- fixed ColorContrastChecker not defined issue
- fixed pinned story groups does not open

### 1.4.0 (16.02.2026)

- added RTL (right-to-left) layout support
- added video support for banner widget
- added banner styling options (background color, dots, progress)
- fixed banner progress indicator behavior
- fixed background color rendering

### 1.2.0 (04.02.2026)

- added canvas widget

### 1.1.0 (26.11.2025)

- added flow for banner to video feed
- added lowest price availability for eu regulations for product related interactive components
- added auto alignment for text component to align texts based on layout direction in config

### 1.0.0 (15.10.2025)

- added storyly placement sdk
- added storyly swipe card widget
- added storyly banner widget
- added storyly story bar widget
- added storyly video feed widget

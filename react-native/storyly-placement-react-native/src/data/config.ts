

/**
 * Formats a product price for display.
 *
 * Called for every price field of a product, including the ones that are not set
 * (`null` or `0`). Return `null` to hide a price.
 *
 * It is called synchronously while widgets are being displayed, so keep it fast and
 * do not use promises, network requests or other long running operations in it.
 */
export type STRPriceFormatter = (price: number | null, currency: string) => string | null;

export interface STRProductConfig {
  priceFormatter?: STRPriceFormatter;
}

export interface STRShareConfig {
  shareUrl?: string;
  facebookAppId?: string;
  appLogoVisibility?: boolean;
}

export interface STRNetworkConfig {
  cdnHost?: string;
  productHost?: string;
  analyticHost?: string;
  placementHost?: string;
}

export interface STRPlacementConfig {
  token: string;
  testMode?: boolean;
  locale?: string;
  layoutDirection?: 'ltr' | 'rtl';
  theme?: 'dark' | 'light';
  customParameter?: string;
  labels?: string[];
  userProperties?: Record<string, string>;

  productConfig?: STRProductConfig;
  shareConfig?: STRShareConfig;
  networkConfig?: STRNetworkConfig;
}

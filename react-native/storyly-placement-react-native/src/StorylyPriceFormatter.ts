/**
 * Storyly Placement - Price formatter bridge
 * Answers the price format requests of the native SDK with the app's `priceFormatter`.
 */

import { NativeEventEmitter } from 'react-native';
import type { STRPriceFormatter } from './data';
import StorylyPlacementProviderNative from './native/StorylyPlacementProviderNative';

const PRICE_FORMAT_EVENT = 'storylyPriceFormat';

interface PriceFormatRequest {
  requestId: number;
  providerId: string;
  price?: string | null;
  currency?: string | null;
}

type PriceFormatterGetter = () => STRPriceFormatter | undefined;

const formatters = new Map<string, PriceFormatterGetter>();
let subscription: { remove: () => void } | null = null;

const parsePrice = (price?: string | null): number | null => {
  if (price == null) return null;
  const value = Number(price);
  return Number.isFinite(value) ? value : null;
};

const onPriceFormatRequest = (data: unknown) => {
  let request: PriceFormatRequest;
  try {
    request = JSON.parse(data as string) as PriceFormatRequest;
  } catch {
    // malformed payload from native; ignored
    return;
  }

  const formatter = formatters.get(request.providerId)?.();
  if (!formatter) {
    StorylyPlacementProviderNative.resolvePriceFormat(request.requestId, false, null);
    return;
  }

  let result: string | null = null;
  try {
    const formatted = formatter(parsePrice(request.price), request.currency ?? '');
    result = typeof formatted === 'string' ? formatted : null;
  } catch {
    // a formatter that throws hides the price
  }
  StorylyPlacementProviderNative.resolvePriceFormat(request.requestId, true, result);
};

/** `getFormatter` is read on every request, so it can return the formatter of the latest render. */
export const registerPriceFormatter = (providerId: string, getFormatter: PriceFormatterGetter) => {
  formatters.set(providerId, getFormatter);
  if (!subscription) {
    subscription = new NativeEventEmitter(StorylyPlacementProviderNative as any).addListener(
      PRICE_FORMAT_EVENT,
      onPriceFormatRequest
    );
  }
};

export const unregisterPriceFormatter = (providerId: string) => {
  formatters.delete(providerId);
};

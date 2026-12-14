/**
 * Storyly Placement - Provider Module
 * Non-view module for PlacementDataProvider implementation
 */

import { useEffect, useState, useMemo, useRef } from 'react';
import { NativeEventEmitter } from 'react-native';
import type {
  PlacementHydrationEvent,
  PlacementLoadEvent,
  PlacementLoadFailEvent,
  STRPlacementConfig,
  STRProductInformation,
  STRProductItem,
} from './data';
import StorylyPlacementProviderNative from './native/StorylyPlacementProviderNative';
import { registerPriceFormatter, unregisterPriceFormatter } from './StorylyPriceFormatter';

export interface STRPlacementDataProviderListener {
  onLoad?: (event: PlacementLoadEvent) => void;
  onLoadFail?: (event: PlacementLoadFailEvent) => void;
  onHydration?: (event: PlacementHydrationEvent) => void;
}

export interface STRPlacementDataProvider {
  providerId: string | null;
  hydrateProducts: (products: STRProductItem[]) => void;
  hydrateWishlist: (products: STRProductInformation[]) => void;
  /** Fetches the placement data again with the current config; widgets already on screen are kept. */
  reload: () => void;
  destroy: () => void;
}

let eventEmitter: NativeEventEmitter | null = null;

const getEventEmitter = (): NativeEventEmitter => {
  if (!eventEmitter) {
    eventEmitter = new NativeEventEmitter(StorylyPlacementProviderNative as any);
  }
  return eventEmitter;
};

let providerIdCounter = 0;

const generateProviderId = (): string => {
  providerIdCounter += 1;
  return `provider_${providerIdCounter}_${Date.now()}`;
};

// Functions cannot cross the bridge; native only needs to know whether a price formatter is set.
const serializeConfig = (config: STRPlacementConfig): string => {
  const { productConfig } = config;
  if (!productConfig) return JSON.stringify(config);
  return JSON.stringify({
    ...config,
    productConfig: {
      ...productConfig,
      hasPriceFormatter: typeof productConfig.priceFormatter === 'function',
    },
  });
};

const setupEventListeners = (
  providerId: string,
  callbacks?: STRPlacementDataProviderListener
): Array<{ remove: () => void }> => {
  const emitter = getEventEmitter();
  const subscriptions: Array<{ remove: () => void }> = [];

  if (callbacks?.onLoad) {
    subscriptions.push(
      emitter.addListener(`${providerId}_onLoad`, (data: unknown) => {
        try {
          const event = JSON.parse(data as string) as PlacementLoadEvent;
          callbacks.onLoad?.(event);
        } catch {
          // malformed payload from native; ignored
        }
      })
    );
  }

  if (callbacks?.onLoadFail) {
    subscriptions.push(
      emitter.addListener(`${providerId}_onLoadFail`, (data: unknown) => {
        try {
          const event = JSON.parse(data as string) as PlacementLoadFailEvent;
          callbacks.onLoadFail?.(event);
        } catch {
          // malformed payload from native; ignored
        }
      })
    );
  }

  if (callbacks?.onHydration) {
    subscriptions.push(
      emitter.addListener(`${providerId}_onHydration`, (data: unknown) => {
        try {
          const event = JSON.parse(data as string) as PlacementHydrationEvent;
          callbacks.onHydration?.(event);
        } catch {
          // malformed payload from native; ignored
        }
      })
    );
  }

  return subscriptions;
};


export const useSTRPlacementDataProvider = (
  config: STRPlacementConfig,
  listener?: STRPlacementDataProviderListener
): STRPlacementDataProvider => {
  const configJson = useMemo(() => serializeConfig(config), [config]);
  const configJsonRef = useRef(configJson);
  configJsonRef.current = configJson;

  const priceFormatterRef = useRef(config.productConfig?.priceFormatter);
  priceFormatterRef.current = config.productConfig?.priceFormatter;

  const [provider, setProvider] = useState<STRPlacementDataProvider>({
    providerId: null,
    hydrateProducts: () => {},
    hydrateWishlist: () => {},
    reload: () => {},
    destroy: () => {},
  });

  const createProviderInstance = (pid: string): STRPlacementDataProvider => ({
      providerId: pid,
      hydrateProducts: (products: STRProductItem[]) => {
        StorylyPlacementProviderNative.hydrateProducts(
          pid,
          JSON.stringify({ products })
        );
      },
      hydrateWishlist: (products: STRProductInformation[]) => {
        StorylyPlacementProviderNative.hydrateWishlist(
          pid,
          JSON.stringify({ products })
        );
      },
      reload: () => {
        // Relies on native updateConfig refetching even when the config is unchanged.
        StorylyPlacementProviderNative.updateConfig(pid, configJsonRef.current);
      },
      destroy: () => {
        StorylyPlacementProviderNative.destroyProvider(pid);
      },
    });

  useEffect(() => {
    const currentProviderId = generateProviderId();
    let destroyed = false;
    StorylyPlacementProviderNative.createProvider(currentProviderId).then(() => {
      if (destroyed) return;
      registerPriceFormatter(currentProviderId, () => priceFormatterRef.current);
      setProvider(createProviderInstance(currentProviderId));
    })

    return () => {
      destroyed = true;
      unregisterPriceFormatter(currentProviderId);
      StorylyPlacementProviderNative.destroyProvider(currentProviderId);
    };
  }, []);

  useEffect(() => {
    if (!provider.providerId) return;
    StorylyPlacementProviderNative.updateConfig(provider.providerId, configJson);
  }, [provider.providerId, configJson]);


  useEffect(() => {
    if (!provider.providerId) return;

    const subscriptions = setupEventListeners(provider.providerId, listener);
    return () => {
      subscriptions.forEach((sub) => sub.remove());
    };
  }, [provider.providerId, listener]);

  return provider;
};

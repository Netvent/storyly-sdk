import type { TurboModule } from 'react-native';
import { TurboModuleRegistry } from 'react-native';


export interface Spec extends TurboModule {
  // Provider lifecycle
  createProvider(providerId: string): Promise<void>;
  destroyProvider(providerId: string): void;

  // Configuration
  updateConfig(providerId: string, config: string): void;

  // Product hydration
  hydrateProducts(providerId: string, productsJson: string): void;
  hydrateWishlist(providerId: string, productsJson: string): void;

  // Price formatter
  resolvePriceFormat(requestId: number, handled: boolean, value: string | null): boolean;

  // Logging
  setLogLevel(level: string): void;

  // Event listeners
  addListener(eventName: string): void;
  removeListeners(count: number): void;
}

// MARK: - Module Export
export default TurboModuleRegistry.get<Spec>('StorylyPlacementProvider');



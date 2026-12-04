import NativeStorylyAnalytics from './newarch/NativeStorylyAnalytics';

export interface StorylyAnalyticsNative {
  // Initializes the analytics module with the given config JSON.
  initialize(config: string): void;

  // Tracks a product analytics event from the given event JSON.
  track(event: string): void;
}

const LINKING_ERROR =
  `The package 'storyly-placement-react-native' doesn't seem to be linked. Make sure: \n\n` +
  '- You rebuilt the app after installing the package\n' +
  '- You are not using Expo managed workflow\n';

const NativeModule = NativeStorylyAnalytics as StorylyAnalyticsNative | null;

export default NativeModule
  ? NativeModule
  : (new Proxy(
      {},
      {
        get() {
          throw new Error(LINKING_ERROR);
        },
      }
    ) as StorylyAnalyticsNative);

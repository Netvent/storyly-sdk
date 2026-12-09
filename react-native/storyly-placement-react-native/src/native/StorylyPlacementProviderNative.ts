import NativeStorylyPlacementProvider from './newarch/NativeStorylyPlacementProvider';
import type { StorylyPlacementProviderNative } from './StorylyPlacementNativeTypes';

const LINKING_ERROR =
  `The package 'storyly-placement-react-native' doesn't seem to be linked. Make sure: \n\n` +
  '- You rebuilt the app after installing the package\n' +
  '- You are not using Expo managed workflow\n';

const NativeModule = NativeStorylyPlacementProvider as StorylyPlacementProviderNative | null;

export default NativeModule
  ? NativeModule
  : (new Proxy(
      {},
      {
        get() {
          throw new Error(LINKING_ERROR);
        },
      }
    ) as StorylyPlacementProviderNative);

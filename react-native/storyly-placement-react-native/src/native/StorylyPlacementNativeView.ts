import type { BaseEvent } from '../data/util';
import StorylyPlacementReactNativeViewNativeComponent, { Commands } from './newarch/StorylyPlacementReactNativeViewNativeComponent';
import type { StorylyPlacementNativeCommands } from './StorylyPlacementNativeTypes';

export const applyBaseEvent = (callback: (event: BaseEvent) => void) => {
  const responseCallback = (event: any) => {
    if (event.nativeEvent.raw) {
      callback(JSON.parse(event.nativeEvent.raw) as BaseEvent);
    } else {
      callback({} as BaseEvent);
    }
  };
  return responseCallback;
};

export const PlacementCommands = Commands as StorylyPlacementNativeCommands;
export default StorylyPlacementReactNativeViewNativeComponent;

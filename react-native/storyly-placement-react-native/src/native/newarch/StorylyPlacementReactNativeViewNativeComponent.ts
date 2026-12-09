/**
 * Storyly Placement - Native View Component Spec
 * New React Native architecture (Fabric) - uses codegen types
 */

import { type CodegenTypes, type ViewProps, type HostComponent, codegenNativeComponent, codegenNativeCommands } from 'react-native';

export type NativeEvent = Readonly<{
  raw?: string;
}>;

export interface StorylyPlacementViewNativeProps extends ViewProps {
  providerId?: string;

  // Widget Events
  onWidgetReady?: CodegenTypes.BubblingEventHandler<NativeEvent>;
  onActionClicked?: CodegenTypes.BubblingEventHandler<NativeEvent>;
  onEvent?: CodegenTypes.BubblingEventHandler<NativeEvent>;
  onFail?: CodegenTypes.BubblingEventHandler<NativeEvent>;
  onVisibilityChange?: CodegenTypes.BubblingEventHandler<NativeEvent>;

  // Product Events
  onProductEvent?: CodegenTypes.BubblingEventHandler<NativeEvent>;
  onUpdateCart?: CodegenTypes.BubblingEventHandler<NativeEvent>;
  onUpdateWishlist?: CodegenTypes.BubblingEventHandler<NativeEvent>;
}

export type StorylyPlacementViewComponentType = HostComponent<StorylyPlacementViewNativeProps>;

export interface NativeCommands {
  callWidget: (viewRef: React.ElementRef<StorylyPlacementViewComponentType>, id: string, method: string, raw: string) => void;

  approveCartChange: (viewRef: React.ElementRef<StorylyPlacementViewComponentType>, responseId: string, raw: string) => void;
  rejectCartChange: (viewRef: React.ElementRef<StorylyPlacementViewComponentType>, responseId: string, raw: string) => void;

  approveWishlistChange: (viewRef: React.ElementRef<StorylyPlacementViewComponentType>, responseId: string, raw: string) => void;
  rejectWishlistChange: (viewRef: React.ElementRef<StorylyPlacementViewComponentType>, responseId: string, raw: string) => void;
}



export const Commands: NativeCommands = codegenNativeCommands<NativeCommands>({
  supportedCommands: [
    'callWidget',
    'approveCartChange',
    'rejectCartChange',
    'approveWishlistChange',
    'rejectWishlistChange',
  ],
});

export const PlacementCommands = Commands;

export default codegenNativeComponent<StorylyPlacementViewNativeProps>(
  'StorylyPlacementReactNativeView'
) as StorylyPlacementViewComponentType;
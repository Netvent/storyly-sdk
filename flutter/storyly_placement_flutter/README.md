# storyly_placement_flutter

A new Flutter plugin project.

## Getting Started

This project is a starting point for a Flutter
[plug-in package](https://flutter.dev/to/develop-plugins),
a specialized package that includes platform-specific implementation code for
Android and/or iOS.

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Logging

Storyly Placement logs are off by default. To opt in, set a log level once at app startup. The level applies to both the Flutter wrapper and the native Storyly Placement SDK.

```dart
import 'package:storyly_placement_flutter/storyly_placement_provider.dart';

await StorylyLog.setLogLevel(STRLogLevel.debug); // debug | warning | error | off
```

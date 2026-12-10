import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';

import 'data/config.dart';

typedef _NativeFormat =
    Pointer<Utf8> Function(
      Pointer<Utf8> providerId,
      Double price,
      Int32 hasPrice,
      Pointer<Utf8> currency,
    );
typedef _NativeRegister =
    Void Function(Pointer<NativeFunction<_NativeFormat>> callback);
typedef _DartRegister =
    void Function(Pointer<NativeFunction<_NativeFormat>> callback);

/// Lets the native SDK call a Dart [STRPriceFormatter] synchronously.
///
/// The native price formatter has to return its result right away, which a
/// method channel cannot do. The native side therefore calls back into Dart
/// directly, and only does so on the thread this bridge was registered from.
/// On any other thread it falls back to the SDK's default formatter.
class StorylyPriceFormatterBridge {
  StorylyPriceFormatterBridge._();

  static final Map<String, STRPriceFormatter> _formatters = {};
  static NativeCallable<_NativeFormat>? _callable;
  static bool _unavailable = false;

  static void setFormatter(String providerId, STRPriceFormatter? formatter) {
    if (formatter == null) {
      _formatters.remove(providerId);
      return;
    }
    _formatters[providerId] = formatter;
    _ensureRegistered();
  }

  static void _ensureRegistered() {
    if (_callable != null || _unavailable) return;
    try {
      final library = Platform.isAndroid
          ? DynamicLibrary.open('libstoryly_placement_flutter_ffi.so')
          : DynamicLibrary.process();
      final register = library.lookupFunction<_NativeRegister, _DartRegister>(
        'sp_register_price_formatter',
      );
      final callable = NativeCallable<_NativeFormat>.isolateLocal(_onFormat);
      register(callable.nativeFunction);
      _callable = callable;
    } catch (error) {
      _unavailable = true;
      debugPrint('[Storyly] price formatter is not available: $error');
    }
  }

  static Pointer<Utf8> _onFormat(
    Pointer<Utf8> providerId,
    double price,
    int hasPrice,
    Pointer<Utf8> currency,
  ) {
    try {
      final formatter = _formatters[providerId.toDartString()];
      if (formatter == null) return nullptr;
      final result = formatter(
        hasPrice != 0 ? price : null,
        currency.toDartString(),
      );
      // Freed by the native side.
      return result == null ? nullptr : result.toNativeUtf8(allocator: malloc);
    } catch (error) {
      debugPrint('[Storyly] price formatter threw: $error');
      return nullptr;
    }
  }
}

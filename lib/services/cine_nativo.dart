import 'package:flutter/services.dart';

/// Encapsulates all platform-channel communication.
/// No widget should ever reference [MethodChannel] or [EventChannel] directly.
class CineNativo {
  static const _methodChannel =
      MethodChannel('com.example.cinemate_app/native');

  static const _eventChannel =
      EventChannel('com.example.cinemate_app/battery_stream');

  /// Returns the current battery level (0–100) or [null] if unavailable.
  ///
  /// Gracefully handles:
  /// - [MissingPluginException]: channel not registered on this platform.
  /// - [PlatformException]: native side returned an error (e.g. emulator).
  static Future<int?> getBatteryLevel() async {
    try {
      final level = await _methodChannel.invokeMethod<int>('getBatteryLevel');
      return level;
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// Stream that emits the battery level (0–100) periodically from the native
  /// side. Emits [null] when the platform channel is unavailable (web/desktop)
  /// or the native side signals an error, so the UI can degrade gracefully.
  ///
  /// The subscription must be cancelled when no longer needed to stop the
  /// native timer and avoid leaks.
  static Stream<int?> get batteryStream {
    try {
      return _eventChannel
          .receiveBroadcastStream()
          .map((event) => event as int?)
          .handleError((_) => null);
    } on MissingPluginException {
      return const Stream.empty();
    }
  }
}

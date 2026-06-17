import 'package:flutter/services.dart';

/// Encapsulates all platform-channel communication.
/// No widget should ever reference [MethodChannel] directly.
class CineNativo {
  static const _channel = MethodChannel('com.example.cinemate_app/native');

  /// Returns the current battery level (0–100) or [null] if unavailable.
  ///
  /// Gracefully handles:
  /// - [MissingPluginException]: channel not registered on this platform
  ///   (web, desktop).
  /// - [PlatformException]: native side returned an error (e.g. emulator).
  static Future<int?> getBatteryLevel() async {
    try {
      final level = await _channel.invokeMethod<int>('getBatteryLevel');
      return level;
    } on MissingPluginException {
      // Platform channel not available (web / desktop)
      return null;
    } on PlatformException {
      // Native side returned result.error(...)
      return null;
    }
  }
}

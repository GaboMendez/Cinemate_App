import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/cine_nativo.dart';

/// Fetches the battery level once via [CineNativo].
/// Returns [null] when the platform channel is unavailable (web/desktop)
/// or the native side signals an error.
final batteryLevelProvider = FutureProvider<int?>((ref) async {
  return CineNativo.getBatteryLevel();
});

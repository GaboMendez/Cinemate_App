import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/cine_nativo.dart';

/// Fetches the battery level once via [CineNativo].
/// Returns [null] when the platform channel is unavailable (web/desktop)
/// or the native side signals an error.
final batteryLevelProvider = FutureProvider<int?>((ref) async {
  return CineNativo.getBatteryLevel();
});

/// Stream that emits the battery level periodically from the native
/// EventChannel. The subscription is automatically cancelled when the
/// provider is disposed (e.g. the ProfileScreen leaves the tree).
final batteryStreamProvider = StreamProvider<int?>((ref) {
  return CineNativo.batteryStream;
});

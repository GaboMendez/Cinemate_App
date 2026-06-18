import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import '../providers/battery_provider.dart';
import '../providers/theme_provider.dart';
import '../router/app_routes.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final batteryAsync = ref.watch(batteryLevelProvider);
    final batteryLive = ref.watch(batteryStreamProvider);
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Perfil',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
      ),
      // Live battery banner — shown reactively whenever the EventChannel emits
      bottomNavigationBar: batteryLive.whenOrNull(
        data: (level) => level == null
            ? null
            : _BatteryBanner(level: level),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 48,
                child: Icon(Icons.person, size: 48),
              ),
              const SizedBox(height: 24),
              const Text(
                'Usuario',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'usuario@cinemate.app',
                style: TextStyle(
                  fontSize: 14,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 32),

              // ── Mi dispositivo card ──────────────────────────────────────
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.phone_android),
                          const SizedBox(width: 8),
                          Text(
                            'Mi dispositivo',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Batería'),
                          batteryAsync.when(
                            loading: () => const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                            error: (err, stack) =>
                                const Text('No disponible en esta plataforma'),
                            data: (level) => level == null
                                ? const Text('No disponible en esta plataforma')
                                : Row(
                                    children: [
                                      Icon(
                                        _batteryIcon(level),
                                        size: 20,
                                        color: _batteryColor(level),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        '$level %',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: _batteryColor(level),
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // -- Apariencia card -------------------------------------------
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(isDark
                              ? Icons.dark_mode
                              : Icons.light_mode),
                          const SizedBox(width: 8),
                          const Text('Modo oscuro'),
                        ],
                      ),
                      Switch(
                        value: isDark,
                        onChanged: (_) =>
                            ref.read(themeProvider.notifier).toggle(),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: () {
                  ref.read(authProvider.notifier).logout();
                  const CatalogRoute().go(context);
                },
                icon: const Icon(Icons.logout),
                label: const Text('Cerrar sesión'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _batteryIcon(int level) {
    if (level >= 95) return Icons.battery_full;
    if (level >= 75) return Icons.battery_6_bar;
    if (level >= 50) return Icons.battery_4_bar;
    if (level >= 25) return Icons.battery_2_bar;
    return Icons.battery_1_bar;
  }

  Color _batteryColor(int level) {
    if (level >= 50) return const Color(0xFF388E3C);
    if (level >= 20) return const Color(0xFFF9A825);
    return const Color(0xFFC62828);
  }
}

/// Reactive battery banner shown at the bottom of [ProfileScreen].
/// Receives its [level] from [batteryStreamProvider] (EventChannel).
class _BatteryBanner extends StatelessWidget {
  const _BatteryBanner({required this.level});

  final int level;

  Color get _color {
    if (level >= 50) return const Color(0xFF388E3C);
    if (level >= 20) return const Color(0xFFF9A825);
    return const Color(0xFFC62828);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      color: _color.withValues(alpha: 0.15),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bolt, color: _color, size: 18),
            const SizedBox(width: 6),
            Text(
              'Batería en tiempo real: $level%',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: _color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

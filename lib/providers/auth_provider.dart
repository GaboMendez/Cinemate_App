import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth_notifier.dart';

/// Riverpod-managed auth state (Fase 4).
///
/// [state] is `true` when the user is logged in.
///
/// GoRouter still uses the [authNotifier] ChangeNotifier singleton for
/// [refreshListenable] and redirect reads. This notifier keeps both in sync:
/// every [login]/[logout] call updates Riverpod state AND notifies GoRouter.
class AuthStateNotifier extends Notifier<bool> {
  @override
  bool build() => authNotifier.isLoggedIn;

  void login() {
    state = true;
    authNotifier.login(); // triggers GoRouter refresh
  }

  void logout() {
    state = false;
    authNotifier.logout(); // triggers GoRouter refresh
  }
}

final authProvider = NotifierProvider<AuthStateNotifier, bool>(
  AuthStateNotifier.new,
);

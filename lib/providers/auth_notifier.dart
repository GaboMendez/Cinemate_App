import 'package:flutter/foundation.dart';

/// Simple auth state backed by a [ChangeNotifier] so that [GoRouter] can
/// listen to it via [refreshListenable] and re-evaluate redirects on change.
///
/// In Fase 4 this will be replaced / wrapped by a Riverpod notifier, but
/// the [ChangeNotifier] contract is kept so GoRouter integration stays clean.
class AuthNotifier extends ChangeNotifier {
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  void login() {
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}

/// Global singleton used by [appRouter]'s [refreshListenable] and redirects.
/// Exposed so that screens (Login, Profile) can call [login]/[logout] without
/// needing Riverpod in Fase 3.
final authNotifier = AuthNotifier();

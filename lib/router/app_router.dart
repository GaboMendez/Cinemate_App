import 'package:go_router/go_router.dart';

import '../data/movies_repository.dart';
import '../providers/auth_notifier.dart';
import '../screens/catalog_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/login_screen.dart';
import '../screens/movie_detail_screen.dart';
import '../screens/profile_screen.dart';
import '../widgets/main_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/catalog',

  /// GoRouter re-evaluates redirects whenever [authNotifier] notifies,
  /// so the protected route reacts immediately on login / logout.
  refreshListenable: authNotifier,

  /// Global redirect:
  /// • Unauthenticated user → /profile  ⟶  /login?from=/profile
  /// • Authenticated user → /login  ⟶  /catalog (already logged in)
  redirect: (context, state) {
    final loggedIn = authNotifier.isLoggedIn;
    final loc = state.matchedLocation;

    if (!loggedIn && loc.startsWith('/profile')) {
      return '/login?from=${Uri.encodeComponent(loc)}';
    }
    if (loggedIn && loc == '/login') {
      return '/catalog';
    }
    return null;
  },

  routes: [
    // ── Tabbed shell ────────────────────────────────────────────────────────
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainShell(navigationShell: navigationShell),
      branches: [
        // Tab 0 — Catálogo
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/catalog',
              builder: (context, state) => const CatalogScreen(),
              routes: [
                GoRoute(
                  path: 'movie/:id',
                  // Validates id before building: bad/unknown ids → /catalog
                  redirect: (context, state) {
                    final raw = state.pathParameters['id'];
                    final id = int.tryParse(raw ?? '');
                    if (id == null) return '/catalog';
                    final exists =
                        MoviesRepository.catalog.any((m) => m.id == id);
                    return exists ? null : '/catalog';
                  },
                  builder: (context, state) {
                    final id = int.parse(state.pathParameters['id']!);
                    final movie = MoviesRepository.catalog
                        .firstWhere((m) => m.id == id);
                    return MovieDetailScreen(movie: movie);
                  },
                ),
              ],
            ),
          ],
        ),

        // Tab 1 — Favoritos
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/favorites',
              builder: (context, state) => const FavoritesScreen(),
            ),
          ],
        ),

        // Tab 2 — Perfil (protected by global redirect above)
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),

    // ── Login (outside the shell — no bottom bar) ────────────────────────
    GoRoute(
      path: '/login',
      builder: (context, state) {
        final from = state.uri.queryParameters['from'];
        return LoginScreen(redirectTo: from);
      },
    ),
  ],
);

import 'package:go_router/go_router.dart';

import '../providers/auth_notifier.dart';
import '../widgets/main_shell.dart';
import 'app_routes.dart';

final appRouter = GoRouter(
  initialLocation: '/catalog',
  refreshListenable: authNotifier,
  redirect: (context, state) {
    final loggedIn = authNotifier.isLoggedIn;
    final loc = state.matchedLocation;
    if (!loggedIn && loc.startsWith('/profile')) {
      return LoginRoute(from: loc).location;
    }
    if (loggedIn && loc == '/login') {
      return const CatalogRoute().location;
    }
    return null;
  },
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(routes: [$catalogRoute]),
        StatefulShellBranch(routes: [$favoritesRoute]),
        StatefulShellBranch(routes: [$profileRoute]),
      ],
    ),
    $loginRoute,
  ],
);



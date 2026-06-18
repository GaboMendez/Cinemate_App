import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/movies_repository.dart';
import '../screens/catalog_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/login_screen.dart';
import '../screens/movie_detail_screen.dart';
import '../screens/profile_screen.dart';

part 'app_routes.g.dart';

@TypedGoRoute<CatalogRoute>(
  path: '/catalog',
  routes: [
    TypedGoRoute<MovieDetailRoute>(path: 'movie/:id'),
  ],
)
class CatalogRoute extends GoRouteData with $CatalogRoute {
  const CatalogRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const CatalogScreen();
}

class MovieDetailRoute extends GoRouteData with $MovieDetailRoute {
  final int id;
  const MovieDetailRoute({required this.id});

  @override
  String? redirect(BuildContext context, GoRouterState state) {
    final exists = MoviesRepository.catalog.any((m) => m.id == id);
    return exists ? null : const CatalogRoute().location;
  }

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final movie = MoviesRepository.catalog.firstWhere((m) => m.id == id);
    return MovieDetailScreen(movie: movie);
  }
}

@TypedGoRoute<FavoritesRoute>(path: '/favorites')
class FavoritesRoute extends GoRouteData with $FavoritesRoute {
  const FavoritesRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const FavoritesScreen();
}

@TypedGoRoute<ProfileRoute>(path: '/profile')
class ProfileRoute extends GoRouteData with $ProfileRoute {
  const ProfileRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ProfileScreen();
}

@TypedGoRoute<LoginRoute>(path: '/login')
class LoginRoute extends GoRouteData with $LoginRoute {
  final String? from;
  const LoginRoute({this.from});

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      LoginScreen(redirectTo: from);
}

import 'package:go_router/go_router.dart';

import '../data/movies_repository.dart';
import '../screens/movie_detail_screen.dart';
import '../screens/movie_list_screen.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const MovieListScreen(),
    ),
    GoRoute(
      path: '/movie/:id',
      redirect: (context, state) {
        final raw = state.pathParameters['id'];
        final id = int.tryParse(raw ?? '');
        if (id == null) return '/';
        final exists = MoviesRepository.catalog.any((m) => m.id == id);
        return exists ? null : '/';
      },
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        final movie = MoviesRepository.catalog.firstWhere((m) => m.id == id);
        return MovieDetailScreen(movie: movie);
      },
    ),
  ],
);

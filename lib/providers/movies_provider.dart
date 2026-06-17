import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/movie.dart';
import '../data/movies_repository.dart';

/// Loads the catalog asynchronously, covering loading / error / data states.
/// Call [retry] from the UI's "Reintentar" button.
class MoviesNotifier extends AsyncNotifier<List<Movie>> {
  @override
  Future<List<Movie>> build() => MoviesRepository().fetchMovies();

  Future<void> retry() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => MoviesRepository().fetchMovies());
  }
}

final moviesProvider = AsyncNotifierProvider<MoviesNotifier, List<Movie>>(
  MoviesNotifier.new,
);

// ── Search query ────────────────────────────────────────────────────────────

/// Holds the current search string typed by the user.
class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void update(String query) => state = query;
}

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(
  SearchQueryNotifier.new,
);

// ── Derived: filtered movies ────────────────────────────────────────────────

/// Combines [moviesProvider] and [searchQueryProvider]: returns the same
/// [AsyncValue] shape so the UI can switch on it uniformly.
///
/// The filtering happens here, not inside a widget — this is the "joya de
/// Riverpod" the task refers to: a provider watching two others.
final filteredMoviesProvider = Provider<AsyncValue<List<Movie>>>((ref) {
  final moviesAsync = ref.watch(moviesProvider);
  final query = ref.watch(searchQueryProvider).trim().toLowerCase();

  return moviesAsync.whenData((movies) {
    if (query.isEmpty) return movies;
    return movies
        .where((m) => m.title.toLowerCase().contains(query))
        .toList();
  });
});

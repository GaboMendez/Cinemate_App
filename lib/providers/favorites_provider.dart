import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/movie.dart';
import 'movies_provider.dart';

/// Stores the set of favourite movie ids for the current session.
/// Use [toggle] to add/remove. Reads [isFavorite] for UI state.
class FavoritesNotifier extends Notifier<Set<int>> {
  @override
  Set<int> build() => {};

  void toggle(int id) {
    final next = Set<int>.from(state);
    if (next.contains(id)) {
      next.remove(id);
    } else {
      next.add(id);
    }
    state = next;
  }

  bool isFavorite(int id) => state.contains(id);
}

final favoritesProvider = NotifierProvider<FavoritesNotifier, Set<int>>(
  FavoritesNotifier.new,
);

/// Derives the list of [Movie] objects whose ids are in the favourites set.
/// Updates instantly whenever either [moviesProvider] or [favoritesProvider]
/// changes — the Favourites tab just watches this.
final favoriteMoviesProvider = Provider<List<Movie>>((ref) {
  final moviesAsync = ref.watch(moviesProvider);
  final ids = ref.watch(favoritesProvider);

  return moviesAsync.whenOrNull(data: (movies) {
        return movies.where((m) => ids.contains(m.id)).toList();
      }) ??
      [];
});

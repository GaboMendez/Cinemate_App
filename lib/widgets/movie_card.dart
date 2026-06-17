import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../data/movie.dart';
import '../providers/favorites_provider.dart';
import 'genre_chip.dart';
import 'rating_badge.dart';

class MovieCard extends ConsumerWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFav = ref.watch(
      favoritesProvider.select((ids) => ids.contains(movie.id)),
    );

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: InkWell(
        onTap: () => context.push('/catalog/movie/${movie.id}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster — fills whatever vertical space remains after the info section
            Expanded(
              child: Hero(
                tag: 'poster-${movie.id}',
                child: Container(
                  width: double.infinity,
                  color: movie.color,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Icon(Icons.movie, color: Colors.white24, size: 64),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: RatingBadge(rating: movie.rating),
                      ),
                      Positioned(
                        top: 4,
                        left: 4,
                        child: IconButton(
                          icon: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: isFav ? Colors.redAccent : Colors.white70,
                          ),
                          onPressed: () => ref
                              .read(favoritesProvider.notifier)
                              .toggle(movie.id),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Info section
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${movie.year}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 8),
                  GenreChip(label: movie.genre.label),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


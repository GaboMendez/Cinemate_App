import 'package:flutter/material.dart';
import '../data/movies_repository.dart';
import '../widgets/movie_card.dart';

/// The main catalog screen.
///
/// Layout decision: uses [LayoutBuilder] to get the parent's constraints and
/// switches between a [GridView] (≥ 600 px wide) and a [ListView] (< 600 px).
/// This is preferred over [MediaQuery] here because it reacts to the actual
/// available width of the widget, not the full screen — which matters if the
/// catalog is ever embedded inside another layout (e.g. a side panel).
class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Cinemate',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;

          if (isWide) {
            // Grid layout: 2 columns up to 599 px, more as width grows.
            final crossAxisCount = (constraints.maxWidth / 220).floor().clamp(2, 6);
            return GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                // poster ratio 2:3 plus ~130 px for the info section below
                childAspectRatio: 0.55,
              ),
              itemCount: MoviesRepository.catalog.length,
              itemBuilder: (context, index) =>
                  MovieCard(movie: MoviesRepository.catalog[index]),
            );
          } else {
            // List layout for narrow screens
            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: MoviesRepository.catalog.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: MovieCard(movie: MoviesRepository.catalog[index]),
              ),
            );
          }
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../data/movies_repository.dart';
import '../widgets/movie_tile.dart';

class MovieListScreen extends StatelessWidget {
  const MovieListScreen({super.key});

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
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: MoviesRepository.catalog.length,
        itemBuilder: (context, index) =>
            MovieTile(movie: MoviesRepository.catalog[index]),
      ),
    );
  }
}

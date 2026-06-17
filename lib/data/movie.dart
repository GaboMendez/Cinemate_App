import 'package:flutter/material.dart';
import 'genre.dart';

class Movie {
  final int id;
  final String title;
  final int year;
  final double rating;
  final Genre genre;
  final String synopsis;
  final Color color;

  const Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.rating,
    required this.genre,
    required this.synopsis,
    required this.color,
  });
}

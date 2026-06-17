import 'dart:math';
import 'package:flutter/material.dart';
import 'genre.dart';
import 'movie.dart';

/// Exception thrown by [MoviesRepository] when the catalog cannot be loaded.
class CatalogException implements Exception {
  final String message;
  final Object? cause;

  const CatalogException(this.message, {this.cause});

  @override
  String toString() =>
      cause != null ? 'CatalogException: $message (caused by $cause)' : 'CatalogException: $message';
}

class MoviesRepository {
  static final _random = Random();

  /// Simulates a remote API call. Returns the full catalog after a short
  /// artificial delay. Fails roughly 1 in 4 times with a [CatalogException].
  Future<List<Movie>> fetchMovies() async {
    // Simulate network latency: 1–2 seconds.
    final delayMs = 1000 + _random.nextInt(1000);
    await Future<void>.delayed(Duration(milliseconds: delayMs));

    // ~25 % failure rate.
    if (_random.nextInt(4) == 0) {
      throw const CatalogException(
        'No se pudo conectar con el servidor. Inténtalo de nuevo.',
      );
    }

    return _catalog;
  }

  /// Public access to the static catalog for look-ups before providers load.
  static List<Movie> get catalog => _catalog;

  static const List<Movie> _catalog = [
    Movie(
      id: 1,
      title: 'Inception',
      year: 2010,
      rating: 8.8,
      genre: Genre.sciFi,
      synopsis:
          'Un ladrón que roba secretos corporativos a través de la tecnología '
          'del sueño recibe el encargo inverso: plantar una idea en la mente '
          'de un CEO. El atraco más ambicioso de la historia comienza.',
      color: Color(0xFF1A237E),
    ),
    Movie(
      id: 2,
      title: 'El caballero oscuro',
      year: 2008,
      rating: 3.0,
      genre: Genre.action,
      synopsis:
          'Batman eleva las apuestas en su guerra contra el crimen. La aparición '
          'del Joker lo obliga a enfrentarse al caos puro y cuestionar si el '
          'fin justifica los medios.',
      color: Color(0xFF212121),
    ),
    Movie(
      id: 3,
      title: 'Interestelar',
      year: 2014,
      rating: 5.6,
      genre: Genre.sciFi,
      synopsis:
          'Un equipo de exploradores viaja a través de un agujero de gusano '
          'para asegurar la supervivencia de la humanidad. El amor y la física '
          'cuántica se entrelazan más allá del tiempo.',
      color: Color(0xFF4A148C),
    ),
    Movie(
      id: 4,
      title: 'Matrix',
      year: 1999,
      rating: 8.7,
      genre: Genre.sciFi,
      synopsis:
          'Un hacker descubre que la realidad que conoce es una simulación '
          'creada por máquinas para mantener a la humanidad bajo control. '
          'La píldora roja lo cambiará todo.',
      color: Color(0xFF1B5E20),
    ),
    Movie(
      id: 5,
      title: 'Parásitos',
      year: 2019,
      rating: 8.5,
      genre: Genre.thriller,
      synopsis:
          'La codicia y la discriminación de clases amenazan la relación '
          'simbiótica recién formada entre la adinerada familia Park y el '
          'clan Kim, que vive en la pobreza.',
      color: Color(0xFF37474F),
    ),
    Movie(
      id: 6,
      title: 'Dune',
      year: 2021,
      rating: 8.0,
      genre: Genre.adventure,
      synopsis:
          'Una noble familia se ve envuelta en una guerra por el control del '
          'activo más valioso de la galaxia. Paul Atreides debe viajar al '
          'planeta más peligroso del universo.',
      color: Color(0xFFE65100),
    ),
    Movie(
      id: 7,
      title: 'Oppenheimer',
      year: 2023,
      rating: 8.9,
      genre: Genre.biography,
      synopsis:
          'La historia del científico J. Robert Oppenheimer y su papel en el '
          'desarrollo de la bomba atómica durante la Segunda Guerra Mundial. '
          'Un logro monumental con consecuencias mundiales.',
      color: Color(0xFF880E4F),
    ),
    Movie(
      id: 8,
      title: 'El Padrino',
      year: 1972,
      rating: 9.2,
      genre: Genre.crime,
      synopsis:
          'El patriarca envejecido de una dinastía del crimen organizado '
          'transfiere el control de su imperio a su hijo reticente. '
          'Una oferta que no puede rechazar desencadena una tragedia.',
      color: Color(0xFF3E2723),
    ),
    Movie(
      id: 9,
      title: 'Pulp Fiction',
      year: 1994,
      rating: 8.9,
      genre: Genre.crime,
      synopsis:
          'Las vidas de dos sicarios, un boxeador, la esposa de un gángster '
          'y dos atracadores se entrelazan en cuatro relatos de violencia y '
          'redención en Los Ángeles.',
      color: Color(0xFF4E342E),
    ),
    Movie(
      id: 10,
      title: 'El señor de los anillos: El retorno del rey',
      year: 2003,
      rating: 9.0,
      genre: Genre.adventure,
      synopsis:
          'Gandalf y Aragorn lideran el mundo de los Hombres contra el ejército '
          'de Sauron, mientras Frodo y Sam se aproximan a los Campos de la '
          'Lava con el Anillo Único.',
      color: Color(0xFF33691E),
    ),
    Movie(
      id: 11,
      title: 'El silencio de los corderos',
      year: 1991,
      rating: 8.6,
      genre: Genre.thriller,
      synopsis:
          'Una joven agente del FBI debe confiar en la ayuda del Dr. Hannibal '
          'Lecter, un brillante psiquiatra y caníbal encarcelado, para atrapar '
          'a otro asesino en serie.',
      color: Color(0xFF263238),
    ),
    Movie(
      id: 12,
      title: 'Coco',
      year: 2017,
      rating: 8.4,
      genre: Genre.animation,
      synopsis:
          'Miguel, un joven apasionado por la música, acaba en el mundo de '
          'los muertos durante el Día de Muertos. Allí descubrirá los '
          'secretos de su familia y el verdadero significado de la memoria.',
      color: Color(0xFFE65100),
    ),
    Movie(
      id: 13,
      title: 'Whiplash',
      year: 2014,
      rating: 8.5,
      genre: Genre.drama,
      synopsis:
          'Un joven baterista ambicioso ingresa en el mejor conservatorio del '
          'país, donde se enfrenta a un instructor implacable que empuja los '
          'límites de lo que es posible.',
      color: Color(0xFFBF360C),
    ),
    Movie(
      id: 14,
      title: 'La gran aventura de Pi',
      year: 2012,
      rating: 7.9,
      genre: Genre.adventure,
      synopsis:
          'Un chico indio naufraga en el Pacífico y comparte un bote salvavidas '
          'con un tigre de Bengala durante 227 días. Un viaje de fe, '
          'supervivencia e imaginación.',
      color: Color(0xFF006064),
    ),
  ];
}

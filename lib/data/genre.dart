enum Genre {
  sciFi('Ciencia ficción'),
  action('Acción'),
  drama('Drama'),
  thriller('Thriller'),
  comedy('Comedia'),
  crime('Crimen'),
  adventure('Aventura'),
  biography('Biografía'),
  horror('Terror'),
  animation('Animación');

  const Genre(this.label);

  /// Human-readable label in Spanish.
  final String label;

  @override
  String toString() => label;
}

part of 'game_bloc.dart';

enum Pantalla {
  exito,
  ingreso,
  inicio,
  mejoresPuntuaciones,
  nuevoJugador,
  peoresPuntuaciones,
}

class GameState {
  final int counter;
  final bool pudoAcertar;
  final String nombre;
  final List<dynamic> ciudades;
  final List<int> puntuacion;
  final List<int> mejorPuntuacion;
  final List<int> peorPuntuacion;
  final Pantalla pantalla;
  GameState({
    this.counter = 0,
    this.pudoAcertar = false,
    this.nombre = '',
    this.ciudades = const [],
    this.puntuacion = const [],
    this.mejorPuntuacion = const [],
    this.peorPuntuacion = const [],
    required this.pantalla,
  });

  GameState copyWith({
    int? counter,
    bool? pudoAcertar,
    String? nombre,
    List? ciudades,
    List<int>? puntuacion,
    List<int>? mejorPuntuacion,
    List<int>? peorPuntuacion,
    Pantalla? pantalla,
  }) => GameState(
    ciudades: ciudades ?? this.ciudades,
    counter: counter ?? this.counter,
    pudoAcertar: pudoAcertar ?? this.pudoAcertar,
    nombre: nombre ?? this.nombre,
    puntuacion: puntuacion ?? this.puntuacion,
    mejorPuntuacion:
        mejorPuntuacion ?? this.mejorPuntuacion,
    peorPuntuacion: peorPuntuacion ?? this.peorPuntuacion,
    pantalla: pantalla ?? this.pantalla,
  );
}

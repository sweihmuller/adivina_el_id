part of 'ranking_cubit.dart';

class RankingState {
  final String nombre;
  final List<int> puntuacion;
  final List<int> mejorPuntuacion;
  final List<int> peorPuntuacion;
  RankingState({
    this.nombre = '',
    this.puntuacion = const [],
    this.mejorPuntuacion = const [],
    this.peorPuntuacion = const [],
  });

  RankingState copyWith({
    String? nombre,
    List<int>? puntuacion,
    List<int>? mejorPuntuacion,
    List<int>? peorPuntuacion,
  }) => RankingState(
    nombre: nombre ?? this.nombre,
    puntuacion: puntuacion ?? this.puntuacion,
    mejorPuntuacion:
        mejorPuntuacion ?? this.mejorPuntuacion,
    peorPuntuacion: peorPuntuacion ?? this.peorPuntuacion,
  );
}

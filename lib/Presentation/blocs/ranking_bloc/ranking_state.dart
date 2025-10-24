part of 'ranking_cubit.dart';

class RankingState {
  final String nombre;
  final List<int> puntuacion;

  RankingState({
    this.nombre = '',
    this.puntuacion = const [],
  });

  RankingState copyWith({
    String? nombre,
    List<int>? puntuacion,
  }) => RankingState(
    nombre: nombre ?? this.nombre,
    puntuacion: puntuacion ?? this.puntuacion,
  );
}

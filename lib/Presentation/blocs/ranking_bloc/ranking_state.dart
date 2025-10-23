part of 'ranking_cubit.dart';

class RankingState {
  final String nombre;

  RankingState({this.nombre = ''});

  RankingState copyWith({String? nombre}) =>
      RankingState(nombre: nombre ?? this.nombre);
}

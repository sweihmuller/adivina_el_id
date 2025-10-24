import 'package:flutter_bloc/flutter_bloc.dart';

part 'ranking_state.dart';

class RankingCubit extends Cubit<RankingState> {
  RankingCubit() : super(RankingState());

  void nombreElegido(String n) {
    emit(state.copyWith(nombre: n));
  }

  bool existeNombre() {
    if (state.nombre.trim() == "") {
      return false;
    }
    return true;
  }

  void ingresarPuntuacion(int nuevaPuntuacion) {
    final nuevaLista = List<int>.from(state.puntuacion)
      ..add(nuevaPuntuacion);
    emit(state.copyWith(puntuacion: nuevaLista));
  }

  void armarRanking(List<int> puntuacion) {
    puntuacion.sort();
    final List<int> mejorPuntuacionLista = puntuacion
        .sublist(0, puntuacion.length.clamp(0, 5));
    final List<int> peorPuntuacionLista = puntuacion
        .sublist(
          puntuacion.length - puntuacion.length.clamp(0, 5),
        );
    emit(
      state.copyWith(
        mejorPuntuacion: mejorPuntuacionLista,
        peorPuntuacion: peorPuntuacionLista,
      ),
    );
  }
}

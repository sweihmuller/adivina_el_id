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

  void armarRanking(int puntuacion) {
    int referencia = 0;
    if (state.puntuacion.length == 1) {
      referencia = puntuacion;
      final nuevaLista = List<int>.from(
        state.mejorPuntuacion,
      )..add(puntuacion);
      emit(state.copyWith(mejorPuntuacion: nuevaLista));
      state.mejorPuntuacion.sort();
    } else if (state.mejorPuntuacion.last > puntuacion) {
      if (state.mejorPuntuacion.length > 4) {
        state.mejorPuntuacion.removeLast();
      }
      final nuevaLista = List<int>.from(
        state.mejorPuntuacion,
      )..add(puntuacion);
      emit(state.copyWith(mejorPuntuacion: nuevaLista));
      state.mejorPuntuacion.sort();
    } else if (puntuacion > referencia ||
        state.peorPuntuacion.isNotEmpty) {
      if (state.peorPuntuacion.length > 4) {
        state.peorPuntuacion.removeAt(0);
      }
      final nuevaLista = List<int>.from(
        state.peorPuntuacion,
      )..add(puntuacion);
      emit(state.copyWith(peorPuntuacion: nuevaLista));
      state.peorPuntuacion.sort();
    }
  }
}

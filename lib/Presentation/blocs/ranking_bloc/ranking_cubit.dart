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
}

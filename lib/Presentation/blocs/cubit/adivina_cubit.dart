import 'package:flutter_bloc/flutter_bloc.dart';

part 'adivina_state.dart';

class AdivinaCubit extends Cubit<AdivinaState> {
  AdivinaCubit() : super(AdivinaState(counter: 0));

  void increaseByFailedTries() {
    emit(state.copyWith(counter: state.counter + 1));
  }

  void pudoAcertar() {
    emit(state.copyWith(pudoAcertar: true));
  }

  void reset() {
    emit(state.copyWith(counter: 0, pudoAcertar: false));
  }
}

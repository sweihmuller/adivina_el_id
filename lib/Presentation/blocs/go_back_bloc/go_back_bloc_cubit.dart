import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'go_back_bloc_state.dart';

class GoBackBlocCubit extends Cubit<GoBackBlocState> {
  GoBackBlocCubit() : super(GoBackBlocInitial());

  void goBack(BuildContext context) {
    Navigator.of(
      context,
    ).popUntil((route) => route.isFirst);
  }

  void restartGame(BuildContext context) {
    Navigator.of(context).pop();
  }
}

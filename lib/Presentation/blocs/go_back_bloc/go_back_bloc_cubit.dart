import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'go_back_bloc_state.dart';

class GoBackBlocCubit extends Cubit<GoBackBlocState> {
  GoBackBlocCubit() : super(GoBackBlocInitial());
}

part of 'adivina_cubit.dart';

class AdivinaState {
  final int counter;

  const AdivinaState({this.counter = 0});

  AdivinaState copyWith({int? counter}) =>
      AdivinaState(counter: counter ?? this.counter);
}

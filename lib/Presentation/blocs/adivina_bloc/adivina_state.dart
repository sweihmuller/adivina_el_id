part of 'adivina_cubit.dart';

class AdivinaState {
  final int counter;
  final bool pudoAcertar;
  const AdivinaState({
    this.counter = 0,
    this.pudoAcertar = false,
  });

  AdivinaState copyWith({
    int? counter,
    bool? pudoAcertar,
  }) => AdivinaState(
    counter: counter ?? this.counter,
    pudoAcertar: pudoAcertar ?? this.pudoAcertar,
  );
}

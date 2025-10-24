part of 'traer_datos_cubit.dart';

class TraerDatosState {
  final List listaCiudades;

  TraerDatosState({this.listaCiudades = const []});

  TraerDatosState copyWith({List? listaCiudades}) =>
      TraerDatosState(
        listaCiudades: listaCiudades ?? this.listaCiudades,
      );
}

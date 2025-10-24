import 'package:adivina_el_id/service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'traer_datos_state.dart';

class TraerDatosCubit extends Cubit<TraerDatosState> {
  final Service service;
  TraerDatosCubit(this.service)
    : super(TraerDatosState(listaCiudades: []));

  Future<void> cargarDatos() async {
    final datosCiudad = await service.getCiudades(true);
    emit(TraerDatosState(listaCiudades: datosCiudad));
  }
}

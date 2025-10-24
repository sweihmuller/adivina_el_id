import 'package:adivina_el_id/service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'traer_datos_state.dart';

class TraerDatosCubit extends Cubit<TraerDatosState> {
  TraerDatosCubit(Service service)
    : super(TraerDatosState(listaCiudades: []));

  void cargarDatos() {
    final datosCiudad = Service().traerDatos();
    emit(TraerDatosState(listaCiudades: datosCiudad));
  }
}

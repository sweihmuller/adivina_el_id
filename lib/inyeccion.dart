import 'package:adivina_el_id/service.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void inyectarServicio() {
  getIt.registerSingleton<Service>(Service());
}

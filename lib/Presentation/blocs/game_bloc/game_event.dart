part of 'game_bloc.dart';

abstract class GameEvent {}

class EmpezarAppEvent extends GameEvent {}

class JugarEvent extends GameEvent {}

class AdivinarEvent extends GameEvent {
  final String idCiudadSeleccionada;
  final String valorIngresado;

  AdivinarEvent({
    required this.idCiudadSeleccionada,
    required this.valorIngresado,
  });
}

class ResetEvent extends GameEvent {}

class GoBackEvent extends GameEvent {}

class IngresarNombreJugadorEvent extends GameEvent {
  final String? nombre;
  IngresarNombreJugadorEvent(this.nombre);
}

class MostrarRankingEvent extends GameEvent {
  final Pantalla pantalla;
  MostrarRankingEvent({required this.pantalla});
}

class ArmarRankingEvent extends GameEvent {
  final int puntuacion;

  ArmarRankingEvent({required this.puntuacion});
}

class GuardarNombreEvent extends GameEvent {}

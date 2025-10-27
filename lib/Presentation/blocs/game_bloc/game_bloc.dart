import 'package:adivina_el_id/service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'game_event.dart';
part 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  GameBloc() : super(GameState(pantalla: Pantalla.inicio)) {
    on<EmpezarAppEvent>(_onEmpezarApp);
    on<JugarEvent>(_onJugar);
    on<AdivinarEvent>(_onAdivinar);
    on<IngresarNombreJugadorEvent>(
      _onIngresarNombreJugador,
    );
    on<ResetEvent>(_onReset);
    on<MostrarRankingEvent>(_onMostrarRanking);
    on<ArmarRankingEvent>(_onArmarRanking);
    on<GoBackEvent>(_onGameBack);
  }
  void _onEmpezarApp(
    EmpezarAppEvent event,
    Emitter<GameState> emit,
  ) {
    emit(state.copyWith(pantalla: Pantalla.inicio));
  }

  void _onJugar(
    JugarEvent event,
    Emitter<GameState> emit,
  ) async {
    final service = Service();
    final List ciudades = await service.getCiudades(true);
    emit(
      state.copyWith(
        counter: 0,
        pudoAcertar: false,
        ciudades: ciudades,
      ),
    );
    if (state.nombre.trim().isEmpty) {
      emit(state.copyWith(pantalla: Pantalla.nuevoJugador));
    } else {
      emit(state.copyWith(pantalla: Pantalla.ingreso));
    }
  }

  void _onGameBack(
    GoBackEvent event,
    Emitter<GameState> emit,
  ) {
    switch (state.pantalla) {
      case Pantalla.exito:
      case Pantalla.ingreso:
      case Pantalla.nuevoJugador:
        emit(state.copyWith(pantalla: Pantalla.inicio));
        break;
      case Pantalla.mejoresPuntuaciones:
      case Pantalla.peoresPuntuaciones:
        emit(state.copyWith(pantalla: Pantalla.exito));
      default:
        emit(state.copyWith(pantalla: Pantalla.inicio));
        break;
    }
  }

  void _onAdivinar(
    AdivinarEvent event,
    Emitter<GameState> emit,
  ) {
    if (event.valorIngresado !=
        event.idCiudadSeleccionada) {
      emit(state.copyWith(counter: state.counter + 1));
    } else {
      emit(
        state.copyWith(
          pantalla: Pantalla.exito,
          pudoAcertar: true,
        ),
      );
      add(ArmarRankingEvent(puntuacion: state.counter));
    }
  }

  void _onIngresarNombreJugador(
    IngresarNombreJugadorEvent event,
    Emitter<GameState> emit,
  ) {
    emit(state.copyWith(nombre: event.nombre));
    add(JugarEvent());
  }

  void _onReset(
    ResetEvent event,
    Emitter<GameState> emit,
  ) async {
    final service = Service();
    final ciudades = await service.getCiudades(true);

    emit(
      state.copyWith(
        pantalla: Pantalla
            .ingreso, // Vuelve a la pantalla principal del juego
        counter: 0,
        pudoAcertar: false,
        ciudades: ciudades,
      ),
    );
  }

  void _onMostrarRanking(
    MostrarRankingEvent event,
    Emitter<GameState> emit,
  ) {
    emit(state.copyWith(pantalla: event.pantalla));
  }

  void _onArmarRanking(
    ArmarRankingEvent event,
    Emitter<GameState> emit,
  ) {
    int puntuacion = event.puntuacion;
    final mejores = List<int>.from(state.mejorPuntuacion);
    final peores = List<int>.from(state.peorPuntuacion);
    if (mejores.isEmpty && peores.isEmpty) {
      mejores.add(puntuacion);
      emit(state.copyWith(mejorPuntuacion: mejores));
      return;
    }
    if (mejores.isEmpty || mejores.last > puntuacion) {
      mejores.add(puntuacion);
      mejores.sort();

      if (mejores.length > 5) mejores.removeLast();
      emit(state.copyWith(mejorPuntuacion: mejores));
      return;
    }
    if (peores.isEmpty && puntuacion > mejores.last ||
        peores.first < puntuacion) {
      peores.add(puntuacion);
      peores.sort();

      if (peores.length > 5) peores.removeAt(0);
      emit(state.copyWith(peorPuntuacion: peores));
      return;
    }
  }
}

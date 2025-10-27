import 'package:adivina_el_id/Presentation/blocs/game_bloc/game_bloc.dart';
import 'package:adivina_el_id/Presentation/screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GameViewScreen extends StatelessWidget {
  const GameViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameBloc, GameState>(
      builder: (context, state) {
        switch (state.pantalla) {
          case Pantalla.exito:
            return const ExitoScreen();
          case Pantalla.ingreso:
            return const IngresoScreen();
          case Pantalla.inicio:
            return const InicioScreen();
          case Pantalla.mejoresPuntuaciones:
            return const MejoresPuntuacionesScreen();
          case Pantalla.nuevoJugador:
            return const NuevoJugadorScreen();
          case Pantalla.peoresPuntuaciones:
            return const PeoresPuntuacionesScreen();
          default:
            return const InicioScreen();
        }
      },
    );
  }
}

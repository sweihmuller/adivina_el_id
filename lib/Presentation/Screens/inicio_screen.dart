import 'package:adivina_el_id/Presentation/Screens/mi_scaffold_screen.dart';
import 'package:adivina_el_id/Presentation/blocs/game_bloc/game_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final game = context.read<GameBloc>();
    return MiScaffoldScreen(
      title: 'Adivina el ID',
      backButton: false,
      body: BlocBuilder<GameBloc, GameState>(
        builder: (context, state) {
          return Center(
            child: Column(
              children: [
                ElevatedButton(
                  onPressed: () {
                    game.add(JugarEvent());
                  },
                  child: Text('Jugar'),
                ),
                if (state.nombre.trim().isNotEmpty)
                  ElevatedButton(
                    onPressed: () {
                      game.add(
                        IngresarNombreJugadorEvent(""),
                      );
                    },
                    child: Text('Cambiar nombre'),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

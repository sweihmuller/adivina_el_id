import 'package:adivina_el_id/Presentation/Screens/mi_scaffold_screen.dart';
import 'package:adivina_el_id/Presentation/blocs/game_bloc/game_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MejoresPuntuacionesScreen extends StatelessWidget {
  const MejoresPuntuacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MiScaffoldScreen(
      title: 'Adivinar el ID',
      backButton: true,
      body: BlocBuilder<GameBloc, GameState>(
        builder: (context, state) {
          if (state.mejorPuntuacion.isEmpty) {
            return Text(
              'Juega para ver tus mejores puntuaciones',
            );
          } else {
            return ListView.builder(
              itemCount: state.mejorPuntuacion.length,
              itemBuilder: (context, index) {
                return Container(
                  child: ListTile(
                    title: Text(
                      state.mejorPuntuacion[index]
                          .toString(),
                    ),
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green,
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}

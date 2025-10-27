import 'package:adivina_el_id/Presentation/blocs/game_bloc/game_bloc.dart';
import 'package:adivina_el_id/Presentation/screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NuevoJugadorScreen extends StatefulWidget {
  const NuevoJugadorScreen({super.key});

  @override
  State<NuevoJugadorScreen> createState() =>
      _NuevoJugadorScreenState();
}

class _NuevoJugadorScreenState
    extends State<NuevoJugadorScreen> {
  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> globalKey =
        GlobalKey<FormState>();
    final TextEditingController nameSelected =
        TextEditingController();
    final game = context.read<GameBloc>();
    return MiScaffoldScreen(
      title: 'Ingrese su nombre',
      backButton: true,
      body: BlocBuilder<GameBloc, GameState>(
        builder: (context, state) {
          return Form(
            key: globalKey,
            child: Column(
              children: [
                TextFormField(
                  controller: nameSelected,
                  validator: (value) {
                    if (value == null || value.isNotEmpty) {
                      return '';
                    }
                  },
                ),

                ElevatedButton(
                  onPressed: () {
                    game.add(
                      IngresarNombreJugadorEvent(
                        nameSelected.text,
                      ),
                    );
                  },
                  child: Text('Jugar'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

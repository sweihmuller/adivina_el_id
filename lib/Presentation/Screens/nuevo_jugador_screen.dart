import 'package:adivina_el_id/Presentation/blocs/ranking_bloc/ranking_cubit.dart';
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
    final GlobalKey<FormState> _globalKey =
        GlobalKey<FormState>();
    final TextEditingController nameSelected =
        TextEditingController();
    final nombre = context.read<RankingCubit>();
    return MiScaffoldScreen(
      body: Form(
        key: _globalKey,
        child: Column(
          children: [
            TextField(controller: nameSelected),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (builder) => IngresoScreen(),
                  ),
                );
                nombre.nombreElegido(nameSelected.text);
              },
              child: Text('Jugar'),
            ),
          ],
        ),
      ),
      title: 'Descubre el ID',
    );
  }
}

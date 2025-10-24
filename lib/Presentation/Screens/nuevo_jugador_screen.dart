import 'package:adivina_el_id/Presentation/blocs/bloc.dart';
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
    final nombre = context.read<RankingCubit>();
    return MiScaffoldScreen(
      body: Form(
        key: globalKey,
        child: Column(
          children: [
            SizedBox(height: 10),
            TextFormField(
              controller: nameSelected,
              decoration: InputDecoration(
                label: Text('Ingrese su nombre'),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value!.isEmpty || value.trim() == "") {
                  return 'Debe ingresar su nombre o apodo';
                }
                return null;
              },
            ),
            ElevatedButton(
              onPressed: () {
                if (globalKey.currentState!.validate()) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (builder) => IngresoScreen(),
                    ),
                  );
                  nombre.nombreElegido(nameSelected.text);
                }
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

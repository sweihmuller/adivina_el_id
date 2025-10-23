import 'package:adivina_el_id/Presentation/screens.dart';
import 'package:flutter/material.dart';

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
    return MiScaffoldScreen(
      body: Form(
        key: _globalKey,
        child: Column(
          children: [
            TextFormField(),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (builder) => IngresoScreen(),
                  ),
                );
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

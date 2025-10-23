import 'package:adivina_el_id/Presentation/screens.dart';
import 'package:flutter/material.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text('Bienvenido'),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => IngresoScreen(),
                ),
              );
            },
            child: Text('Iniciar juego'),
          ),
        ],
      ),
    );
  }
}

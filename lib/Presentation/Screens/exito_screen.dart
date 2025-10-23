import 'package:adivina_el_id/Presentation/blocs/cubit/adivina_cubit.dart';
import 'package:flutter/material.dart';

class ExitoScreen extends StatelessWidget {
  const ExitoScreen({super.key, required this.intentos});

  final AdivinaCubit intentos;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text('Acertaste!'),
            Image(
              image: NetworkImage(
                'https://www.vhv.rs/dpng/d/388-3887616_imagen-pulgar-arriba-png-png-download-thumbs-up.png',
              ),
            ),
            Text(
              'Has acertado luego de ${intentos.state.counter} intentos.',
            ),
            IconButton.filled(
              onPressed: () {
                Navigator.of(
                  context,
                ).popUntil((route) => route.isFirst);
                intentos.reset();
              },
              icon: Icon(Icons.home_filled),
            ),
          ],
        ),
      ),
    );
  }
}

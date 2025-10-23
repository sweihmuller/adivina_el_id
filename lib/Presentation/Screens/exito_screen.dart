import 'package:adivina_el_id/Presentation/Screens/mi_scaffold_screen.dart';
import 'package:adivina_el_id/Presentation/blocs/adivina_bloc/adivina_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExitoScreen extends StatelessWidget {
  const ExitoScreen({super.key, required this.intentos});

  final AdivinaCubit intentos;

  @override
  Widget build(BuildContext context) {
    return MiScaffoldScreen(
      title: 'Descubre el ID',
      backButton: true,
      body: Center(
        child: Column(
          children: [
            Text('Acertaste!'),
            Image(
              image: NetworkImage(
                'https://www.vhv.rs/dpng/d/388-3887616_imagen-pulgar-arriba-png-png-download-thumbs-up.png',
              ),
            ),
            BlocBuilder<AdivinaCubit, AdivinaState>(
              builder: (context, state) {
                if (intentos.state.counter > 1) {
                  return Text(
                    'Has acertado luego de ${intentos.state.counter} intentos.',
                  );
                }
                if (intentos.state.counter == 1) {
                  return Text(
                    'Has acertado luego de ${intentos.state.counter} intento.',
                  );
                }
                return Text('Has en el primer intento');
              },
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

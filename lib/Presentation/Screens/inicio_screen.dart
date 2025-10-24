import 'package:adivina_el_id/Presentation/blocs/bloc.dart';
import 'package:adivina_el_id/Presentation/screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nombre = context.read<RankingCubit>();
    return Scaffold(
      body: Column(
        children: [
          Text('Bienvenido'),
          ElevatedButton(
            onPressed: () {
              final hayNombre = context
                  .read<RankingCubit>();
              if (!hayNombre.existeNombre()) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (builder) =>
                        NuevoJugadorScreen(),
                  ),
                );
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (builder) => IngresoScreen(),
                  ),
                );
              }
            },
            child: Text('Iniciar juego'),
          ),
          Center(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (builder) =>
                            MejoresPuntuacionesScreen(),
                      ),
                    );
                  },
                  child: Text('Ver mejores puntuaciones'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (builder) =>
                            PeoresPuntuacionesScreen(),
                      ),
                    );
                  },
                  child: Text('Ver peores puntuaciones'),
                ),
              ],
            ),
          ),
          BlocBuilder<RankingCubit, RankingState>(
            builder: (context, state) {
              if (nombre.existeNombre()) {
                return ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (builder) =>
                            NuevoJugadorScreen(),
                      ),
                    );
                  },
                  child: Text('Cambiar nombre'),
                );
              }
              return SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}

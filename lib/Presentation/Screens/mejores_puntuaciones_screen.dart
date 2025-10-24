import 'package:adivina_el_id/Presentation/Screens/mi_scaffold_screen.dart';
import 'package:adivina_el_id/Presentation/blocs/ranking_bloc/ranking_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MejoresPuntuacionesScreen extends StatelessWidget {
  const MejoresPuntuacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ranking = context.read<RankingCubit>();
    return MiScaffoldScreen(
      title: 'Adivinar el ID',
      backButton: false,
      body: BlocBuilder<RankingCubit, RankingState>(
        builder: (context, state) {
          if (ranking.state.mejorPuntuacion.isEmpty) {
            return Text('No hay puntuaciones hechas');
          } else {
            return ListView.builder(
              itemCount:
                  ranking.state.mejorPuntuacion.length,
              itemBuilder: (context, index) {
                return Container(
                  child: ListTile(
                    title: Text(
                      ranking.state.mejorPuntuacion[index]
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

import 'package:adivina_el_id/Presentation/blocs/game_bloc/game_bloc.dart';
import 'package:adivina_el_id/Presentation/screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExitoScreen extends StatelessWidget {
  const ExitoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final game = context.read<GameBloc>();
    return MiScaffoldScreen(
      title: 'Descubre el ID',
      backButton: true,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text('¡Acertaste!'),
              Image.network(
                'https://www.vhv.rs/dpng/d/388-3887616_imagen-pulgar-arriba-png-png-download-thumbs-up.png',
                height: 150,
              ),
              BlocBuilder<GameBloc, GameState>(
                builder: (context, state) {
                  if (state.counter > 1) {
                    return Text(
                      'Has acertado luego de ${state.counter} intentos.',
                    );
                  } else if (state.counter == 1) {
                    return Text(
                      'Has acertado luego de ${state.counter} intento.',
                    );
                  } else {
                    return const Text(
                      '¡Has acertado en el primer intento!',
                    );
                  }
                },
              ),
              const SizedBox(height: 20),
              BlocBuilder<GameBloc, GameState>(
                builder: (context, state) {
                  return Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            const Text(
                              'Mejores puntuaciones',
                            ),
                            SizedBox(
                              height: 200,
                              child: ListView.builder(
                                itemCount: state
                                    .mejorPuntuacion
                                    .length,
                                itemBuilder: (context, index) {
                                  return Card(
                                    child: ListTile(
                                      title: Text(
                                        state
                                            .mejorPuntuacion[index]
                                            .toString(),
                                      ),
                                    ),
                                    color: Colors.green,
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            const Text(
                              ' Peores puntuaciones',
                            ),
                            SizedBox(
                              height: 200,
                              child: ListView.builder(
                                itemCount: state
                                    .peorPuntuacion
                                    .length,
                                itemBuilder: (context, index) {
                                  return Card(
                                    child: ListTile(
                                      title: Text(
                                        state
                                            .peorPuntuacion[index]
                                            .toString(),
                                      ),
                                    ),
                                    color: Colors.orange,
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  game.add(ResetEvent());
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (builder) => IngresoScreen(),
                    ),
                  );
                },
                child: const Text('Volver a intentarlo'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  game.add(
                    MostrarRankingEvent(
                      pantalla:
                          Pantalla.mejoresPuntuaciones,
                    ),
                  );
                },
                child: const Text(
                  'Ver mejores puntuaciones',
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  game.add(
                    MostrarRankingEvent(
                      pantalla: Pantalla.peoresPuntuaciones,
                    ),
                  );
                },
                child: const Text(
                  'Ver peores puntuaciones',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

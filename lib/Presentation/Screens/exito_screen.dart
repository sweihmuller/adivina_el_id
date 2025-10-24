import 'package:adivina_el_id/Presentation/Screens/mejores_puntuaciones_screen.dart';
import 'package:adivina_el_id/Presentation/Screens/mi_scaffold_screen.dart';
import 'package:adivina_el_id/Presentation/Screens/peores_puntuaciones_screen.dart';
import 'package:adivina_el_id/Presentation/blocs/adivina_bloc/adivina_cubit.dart';
import 'package:adivina_el_id/Presentation/blocs/go_back_bloc/go_back_bloc_cubit.dart';
import 'package:adivina_el_id/Presentation/blocs/ranking_bloc/ranking_cubit.dart';
import 'package:back_button_interceptor/back_button_interceptor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExitoScreen extends StatefulWidget {
  const ExitoScreen({super.key, required this.intentos});

  final AdivinaCubit intentos;

  @override
  State<ExitoScreen> createState() => _ExitoScreenState();
}

class _ExitoScreenState extends State<ExitoScreen> {
  @override
  void initState() {
    super.initState();
    BackButtonInterceptor.add(_backPressed);
  }

  @override
  void dispose() {
    super.dispose();
    BackButtonInterceptor.remove(_backPressed);
  }

  bool _backPressed(
    bool stopDefaultButtonEvent,
    RouteInfo info,
  ) {
    final goBackCubit = context.read<GoBackBlocCubit>();
    goBackCubit.restartGame(context);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final goBackCubit = context.read<GoBackBlocCubit>();
    final intentosCubit = context.watch<AdivinaCubit>();
    final ranking = context.watch<RankingCubit>();
    return MiScaffoldScreen(
      title: 'Descubre el ID',
      backButton: true,
      body: Center(
        child: SingleChildScrollView(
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
                  if (widget.intentos.state.counter > 1) {
                    return Text(
                      'Has acertado luego de ${widget.intentos.state.counter} intentos.',
                    );
                  }
                  if (widget.intentos.state.counter == 1) {
                    return Text(
                      'Has acertado luego de ${widget.intentos.state.counter} intento.',
                    );
                  }
                  return Text('Has en el primer intento');
                },
              ),
              ElevatedButton(
                onPressed: () {
                  goBackCubit.restartGame(context);
                  intentosCubit.reset();
                },
                child: Text('Volver a intentarlo'),
              ),
              Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        const Text('Mejores puntuaciones'),
                        SizedBox(
                          height: 200,
                          child: ListView.builder(
                            itemCount: ranking
                                .state
                                .mejorPuntuacion
                                .length,
                            itemBuilder: (context, index) {
                              return Card(
                                child: ListTile(
                                  title: Text(
                                    ranking
                                        .state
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
                        const Text(' Peores puntuaciones'),
                        SizedBox(
                          height: 200,
                          child: ListView.builder(
                            itemCount: ranking
                                .state
                                .peorPuntuacion
                                .length,
                            itemBuilder: (context, index) {
                              return Card(
                                child: ListTile(
                                  title: Text(
                                    ranking
                                        .state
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
            ],
          ),
        ),
      ),
    );
  }
}

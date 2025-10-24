import 'package:adivina_el_id/Presentation/blocs/bloc.dart';
import 'package:adivina_el_id/Presentation/screens.dart';
import 'package:adivina_el_id/inyeccion.dart';
import 'package:adivina_el_id/service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

export 'Presentation/blocs/bloc.dart';
export 'Presentation/screens.dart';

void main() {
  inyectarServicio();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AdivinaCubit()),
        BlocProvider(create: (_) => GoBackBlocCubit()),
        BlocProvider(create: (_) => RankingCubit()),
        BlocProvider(
          create: (_) => TraerDatosCubit(getIt<Service>()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MiScaffoldScreen(
        backButton: false,
        body: InicioScreen(),
        title: 'Adivina el ID',
      ),
    );
  }
}

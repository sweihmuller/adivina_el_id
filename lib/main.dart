import 'package:adivina_el_id/Presentation/blocs/game_bloc/game_bloc.dart';
import 'package:adivina_el_id/Presentation/screens.dart';
import 'package:adivina_el_id/inyeccion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  inyectarServicio();
  runApp(
    MultiBlocProvider(
      providers: [BlocProvider(create: (_) => GameBloc())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GameViewScreen(),
    );
  }
}

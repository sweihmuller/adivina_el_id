import 'package:adivina_el_id/Presentation/blocs/game_bloc/game_bloc.dart';
import 'package:back_button_interceptor/back_button_interceptor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MiScaffoldScreen extends StatefulWidget {
  const MiScaffoldScreen({
    super.key,
    required this.body,
    required this.title,
    this.backButton = false,
  });

  final Widget body;
  final String? title;
  final bool backButton;

  @override
  State<MiScaffoldScreen> createState() =>
      _MiScaffoldScreenState();
}

class _MiScaffoldScreenState
    extends State<MiScaffoldScreen> {
  final bool backButton = false;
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
    if (widget.backButton) {
      context.read<GameBloc>().add(GoBackEvent());
      return true; // <-- Detiene el comportamiento nativo del botón
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title ?? ''),
        leading: widget.backButton
            ? IconButton(
                onPressed: () {
                  context.read<GameBloc>().add(
                    GoBackEvent(),
                  );
                },
                icon: Icon(Icons.arrow_downward_sharp),
              )
            : null,
        actions: null,
      ),
      body: widget.body,
    );
  }
}

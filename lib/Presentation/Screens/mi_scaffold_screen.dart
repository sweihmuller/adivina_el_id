import 'package:adivina_el_id/Presentation/blocs/bloc.dart';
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
  final String title;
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
    final goBackCubit = context.read<GoBackBlocCubit>();
    goBackCubit.goBack(context);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final goBackCubit = context.watch<GoBackBlocCubit>();
    final intentosCubit = context.watch<AdivinaCubit>();
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            widget.title,
            style: TextStyle(
              color: Colors.black,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        leading: widget.backButton
            ? IconButton(
                onPressed: () {
                  goBackCubit.goBack(context);
                  intentosCubit.reset();
                },
                icon: Icon(Icons.arrow_back_ios_outlined),
              )
            : null,
        actions: null,
      ),
      body: widget.body,
    );
  }
}

import 'package:adivina_el_id/Model/dummy_cities.dart';
import 'package:adivina_el_id/Presentation/blocs/game_bloc/game_bloc.dart';
import 'package:adivina_el_id/Presentation/screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IngresoScreen extends StatefulWidget {
  const IngresoScreen({super.key});

  @override
  State<IngresoScreen> createState() =>
      _IngresoScreenState();
}

class _IngresoScreenState extends State<IngresoScreen> {
  final TextEditingController numberSelected =
      TextEditingController();
  String? selectedCity;
  @override
  void initState() {
    super.initState();
    selectedCity = cities.first['Id'];
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> globalKey =
        GlobalKey<FormState>();
    final game = context.read<GameBloc>();
    return MiScaffoldScreen(
      title: 'Descubre el ID',
      backButton: true,
      body: BlocBuilder<GameBloc, GameState>(
        builder: (context, state) {
          return Column(
            children: [
              DropdownButton(
                value: selectedCity,
                items: state.ciudades.map((city) {
                  return DropdownMenuItem<String>(
                    value: city['Id'],
                    child: Text(city['Name']),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCity = value.toString();
                  });
                },
              ),

              BlocBuilder<GameBloc, GameState>(
                builder: (context, state) {
                  if (state.counter > 0 &&
                      !state.pudoAcertar) {
                    return Text(
                      "Id Ingresado Incorrecto. Ya ha Intentado: ${state.counter} veces",
                    );
                  }
                  return SizedBox.shrink();
                },
              ),

              Title(
                color: Colors.white,
                child: Text('Ingrese el Id de esa Ciudad'),
              ),
              Form(
                key: globalKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: numberSelected,
                      decoration: InputDecoration(
                        label: Text('Ingrese su nombre'),
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter
                            .digitsOnly,
                      ],
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty) {
                          return 'El campo no puede estar vacío';
                        }
                        return null;
                      },
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (selectedCity != null &&
                            numberSelected
                                .text
                                .isNotEmpty) {
                          game.add(
                            AdivinarEvent(
                              idCiudadSeleccionada:
                                  selectedCity!,
                              valorIngresado:
                                  numberSelected.text,
                            ),
                          );
                        }
                      },
                      child: const Text('Adivinar'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

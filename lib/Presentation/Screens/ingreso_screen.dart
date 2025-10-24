import 'package:adivina_el_id/Model/dummy_cities.dart';
import 'package:adivina_el_id/Presentation/blocs/bloc.dart';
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
    final intentos = context.read<AdivinaCubit>();
    final ranking = context.read<RankingCubit>();
    final cities = context
        .read<TraerDatosCubit>()
        .cargarDatos();
    return MiScaffoldScreen(
      title: 'Descubre el ID',
      backButton: true,
      body: BlocBuilder<TraerDatosCubit, TraerDatosState>(
        builder: (context, state) {
          return Column(
            children: [
              DropdownButton(
                value: selectedCity,
                items: state.listaCiudades.map((city) {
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
              BlocListener<AdivinaCubit, AdivinaState>(
                listener: (context, state) {
                  if (intentos.state.pudoAcertar) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ExitoScreen(intentos: intentos),
                      ),
                    );
                  }
                },
                child: BlocBuilder<AdivinaCubit, AdivinaState>(
                  builder: (context, state) {
                    if (intentos.state.counter > 0 &&
                        !intentos.state.pudoAcertar) {
                      return Text(
                        "Id Ingresado Incorrecto. Ya ha Intentado: ${intentos.state.counter} veces",
                      );
                    }
                    return SizedBox.shrink();
                  },
                ),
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
                        if (globalKey.currentState!
                            .validate()) {
                          String numberValue =
                              numberSelected.text;
                          if (selectedCity != numberValue) {
                            intentos
                                .increaseByFailedTries();
                          } else {
                            intentos.pudoAcertar();
                            ranking.ingresarPuntuacion(
                              intentos.state.counter,
                            );
                            ranking.armarRanking(
                              intentos.state.counter,
                            );
                          }
                        }
                      },

                      child: Text('Adivinar'),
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

import 'package:adivina_el_id/Model/dummy_cities.dart';
import 'package:adivina_el_id/Presentation/blocs/cubit/adivina_cubit.dart';
import 'package:adivina_el_id/Presentation/screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IngresoScreen extends StatefulWidget {
  const IngresoScreen({super.key});

  @override
  State<IngresoScreen> createState() =>
      _IngresoScreenState();
}

class _IngresoScreenState extends State<IngresoScreen> {
  final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>();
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
    final intentos = context.read<AdivinaCubit>();
    return Scaffold(
      appBar: AppBar(title: Text('Descubre el ID')),
      body: Column(
        children: [
          DropdownButton(
            value: selectedCity,
            items: cities.map((city) {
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
                    builder: (context) => ExitoScreen(
                      intentos: intentos.state.counter,
                    ),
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
            child: Column(
              children: [
                TextField(
                  controller: numberSelected,
                  keyboardType: TextInputType.number,
                ),
                ElevatedButton(
                  onPressed: () {
                    String numberValue =
                        numberSelected.text;
                    if (selectedCity != numberValue) {
                      intentos.increaseByFailedTries();
                    } else {
                      intentos.pudoAcertar();
                    }
                  },
                  child: Text('Adivinar'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

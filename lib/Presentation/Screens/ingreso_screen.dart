import 'package:adivina_el_id/Model/dummy_cities.dart';
import 'package:flutter/material.dart';

class IngresoScreen extends StatefulWidget {
  const IngresoScreen({super.key});

  @override
  State<IngresoScreen> createState() =>
      _IngresoScreenState();
}

class _IngresoScreenState extends State<IngresoScreen> {
  String? selectedCity;
  @override
  void initState() {
    super.initState();
    selectedCity = cities.first['Id'];
  }

  @override
  Widget build(BuildContext context) {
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
          Title(
            color: Colors.white,
            child: Text('Ingrese el Id de esa Ciudad'),
          ),
          Form(
            child: Column(
              children: [
                TextField(
                  keyboardType: TextInputType.number,
                ),
                ElevatedButton(
                  onPressed: () {},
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

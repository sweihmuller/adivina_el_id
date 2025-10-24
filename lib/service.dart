import 'dart:convert';

import 'package:adivina_el_id/Model/dummy_cities.dart';
import 'package:http/http.dart' as http;

class Service {
  Future<List> getCiudades(bool mockUpEnable) async {
    if (mockUpEnable) {
      return cities.toList();
    } else {
      final response = await http.get(
        Uri.parse("http://192.168.47.47/api/getciudades."),
      );
      return json.decode(response.body);
    }
  }
}

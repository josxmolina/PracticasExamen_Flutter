import 'dart:convert';
import 'package:examen_1/model/empleado.dart';
import 'package:http/http.dart' as http;

class JsonService {
  static Future<List<Empleado>> listar() async {
    try {
      var url = Uri.parse("https://jsonplaceholder.typicode.com/users");
      var respuesta = await http.get(
        url,
        headers: {
          "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36",
          "Accept": "application/json",
        },
      );

      if (respuesta.statusCode == 200) {
        List<dynamic> data = jsonDecode(respuesta.body);
        return data
            .map<Empleado>(
              (json) => Empleado(
                nombre: json['name'] ?? '',
                email: json['email'] ?? '',
              ),
            )
            .toList();
      } else {
        throw Exception('El servidor respondió con código: ${respuesta.statusCode}');
      }
    } catch (e) {
      throw Exception('Detalle del fallo: $e');
    }
  }
}
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:pokeapi/models/pokemon.dart';

class PokemonService {
  Future<Pokemon?> buscarPokemon(String nombrePokemon) async {
    var url = Uri.parse('https://pokeapi.co/api/v2/pokemon/$nombrePokemon');
    var respuesta = await http.get(url);
    
    if (respuesta.statusCode == 200) {
      var datosPokemon = jsonDecode(respuesta.body);
      var nombre = datosPokemon["name"];
      var imageUrl = datosPokemon["sprites"]["front_default"];
      Pokemon pokemon = Pokemon(nombre: nombre, imageUrl: imageUrl);
      return pokemon;
    } else {
      return null;
    }
  }
}
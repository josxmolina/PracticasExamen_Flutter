import 'package:flutter/material.dart';
import 'package:pokeapi/models/pokemon.dart';
import 'package:pokeapi/service/pokemon_service.dart';
import 'package:pokeapi/widget/card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PokemonService service = PokemonService();
  String pokemonBuscar = "";
  String textoRespuesta = "";
  Pokemon? pokemonEncontrado;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PokeMaster", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 255, 0, 0),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextField(
                decoration: const InputDecoration(
                  hintText: "Introduce el nombre del pokemon",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (text) {
                  setState(() {
                    pokemonBuscar = text;
                  });
                },
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    if (pokemonBuscar.isEmpty) return;

                    Pokemon? pokemon = await service.buscarPokemon(
                      pokemonBuscar.toLowerCase().trim(),
                    );

                    setState(() {
                      if (pokemon != null) {
                        pokemonEncontrado = pokemon;
                        textoRespuesta = "";
                      } else {
                        pokemonEncontrado = null;
                        textoRespuesta = "No se encontró el pokemon";
                      }
                    });
                  },
                  icon: const Icon(Icons.catching_pokemon, color: Colors.white),
                  label: const Text(
                    "Buscar Pokémon",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 255, 0, 0),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              if (textoRespuesta.isNotEmpty)
                Text(
                  textoRespuesta,
                  style: const TextStyle(color: Colors.red, fontSize: 20),
                ),
              if (pokemonEncontrado != null)
                PokeWidget(pokemon: pokemonEncontrado!),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:pokeapi/models/pokemon.dart';

class PokeWidget extends StatefulWidget {
  final Pokemon pokemon;

  const PokeWidget({super.key, required this.pokemon});

  @override
  State<PokeWidget> createState() => _PokeWidgetState();
}

class _PokeWidgetState extends State<PokeWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 300,
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
            widget.pokemon.imageUrl,
            width: 200,
            height: 150,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 10),
          Text(
            widget.pokemon.nombre,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

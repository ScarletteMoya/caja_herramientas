import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PokemonView extends StatefulWidget {
  const PokemonView({super.key});

  @override
  State<PokemonView> createState() => _PokemonViewState();
}

class _PokemonViewState extends State<PokemonView> {
  String? pokemonSeleccionado;
  bool cargando = false;
  Map<String, dynamic>? datosPokemon;

  final List<String> listaPokemon = [
    'pikachu',
    'bulbasaur',
    'charmander',
    'squirtle',
    'jigglypuff',
  ];

  Future<void> obtenerPokemon(String nombre) async {
    setState(() {
      cargando = true;
      datosPokemon = null;
    });

    final url = Uri.parse('https://pokeapi.co/api/v2/pokemon/$nombre');
    try {
      final respuesta = await http.get(url);
      if (respuesta.statusCode == 200) {
        final data = json.decode(respuesta.body);
        setState(() {
          datosPokemon = data;
        });
      }
    } catch (e) {
      setState(() {
        datosPokemon = null;
      });
    }

    setState(() {
      cargando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokémon')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButton<String>(
              hint: const Text('Selecciona un Pokémon'),
              value: pokemonSeleccionado,
              items: listaPokemon.map((poke) {
                return DropdownMenuItem(
                  value: poke,
                  child: Text(poke[0].toUpperCase() + poke.substring(1)),
                );
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  pokemonSeleccionado = valor;
                });
                if (valor != null) {
                  obtenerPokemon(valor);
                }
              },
            ),
            const SizedBox(height: 20),
            if (cargando) const CircularProgressIndicator(),
            if (!cargando && datosPokemon != null)
              Column(
                children: [
                  Image.network(
                    datosPokemon!['sprites']['front_default'] ??
                        'https://via.placeholder.com/150',
                    height: 150,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Experiencia base: ${datosPokemon!['base_experience']}',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Habilidades: ${datosPokemon!['abilities'].map((a) => a['ability']['name']).join(', ')}',
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

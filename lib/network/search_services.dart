import 'dart:convert';
import 'package:http/http.dart' as http;

class SearchServices {
  // Endpoint principal para obtener todos los Pokémon
  String allPokemonUrl = 'https://pokeapi.co/api/v2/pokemon?limit=1025&offset=0';

  // Método principal para filtrar Pokémon por tipo
  Future<List<Map<String, dynamic>>> fetchPokemonByType(String type, ) async {
    try {
      // Obtener la lista completa de Pokémon
      final response = await http.get(
        Uri.parse(allPokemonUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<Map<String, dynamic>> pokemonList =
            List<Map<String, dynamic>>.from(data['results']);

        final List<Map<String, dynamic>> filteredPokemons = [];

        // Iterar sobre cada Pokémon y obtener detalles
        for (var pokemon in pokemonList) {
          final pokemonDetail = await fetchPokemonDetails(pokemon['name']);
          if (pokemonDetail != null &&
              (pokemonDetail['types'] as List<String>).contains(type)) {
            filteredPokemons.add(pokemonDetail);
          }
        }

        return filteredPokemons;
      } else {
        print('Error HTTP (todos los Pokémon): ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Error al obtener los Pokémon por tipo: $e');
      return [];
    }
  }

  // Método para obtener detalles de un Pokémon
  Future<Map<String, dynamic>?> fetchPokemonDetails(String pokemonName) async {
    final pokemonUrl = 'https://pokeapi.co/api/v2/pokemon/$pokemonName/';
    try {
      final response = await http.get(
        Uri.parse(pokemonUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // Crear un Map con los datos requeridos
        final Map<String, dynamic> pokemonInfo = {
          'name': data['name'],
          'front_sprite': data['sprites']['front_default'],
          'types': List<String>.from(
              data['types'].map((typeInfo) => typeInfo['type']['name'])),
          'weight': data['weight'],
        };

        return pokemonInfo;
      } else {
        print('Error HTTP (detalles de Pokémon): ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error al obtener los detalles de $pokemonName: $e');
      return null;
    }
  }
}

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pokedex_x/global_resources.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PokedexServices {
  String urlAPI = 'https://pokeapi.co/api/v2/';

  Future<bool> login(Map<String, dynamic> postLogin) async {
    print("El usuario ingresó $postLogin");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int idPokemon = postLogin['id'];
    String namePokemon = postLogin['name'];

    try {
      final response = await http.get(
        Uri.parse('${urlAPI}pokemon/$idPokemon'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        String namePokedex = data['name'];

        bool success = namePokedex == namePokemon;
        if (success) {
          await prefs.setString('namePokemon', namePokemon);
          print('Inicio de sesión exitoso');
        } else {
          print('Error: No ha podido iniciar sesión.');
        }
        return success;
      } else {
        print('Error HTTP: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      print('Error durante el login: $e');
      return false;
    }
  }

  Future logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('namePokemon');
  }

  Future<List<Map<String, dynamic>>> getRegions() async {
    try {
      final response = await http.get(
        Uri.parse('${urlAPI}pokedex?limit=35'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final results = List<Map<String, dynamic>>.from(data['results']);

        // Filtrar regiones excluyendo las que tienen el prefijo 'updated-'
        final filteredRegions = results
            .where((region) => !region['name'].startsWith('updated-'))
            .map((region) => {'name': region['name'], 'url': region['url']})
            .toList();

        return filteredRegions;
      } else {
        print('Error HTTP: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Error durante la llamada: $e');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> getPokemonsRegion(int regionID) async {
    try {
      final response = await http.get(
        Uri.parse('${urlAPI}pokedex/$regionID/'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final pokemonEntries =
            List<Map<String, dynamic>>.from(data['pokemon_entries']);

        // Iterar por cada Pokémon y obtener su información básica
        final List<Map<String, dynamic>> pokemonDetails = [];

        for (var entry in pokemonEntries) {
          final pokemonName = entry['pokemon_species']['name'];
          final pokemonDetail = await getPokemonDetails(pokemonName);
          if (pokemonDetail != null) {
            pokemonDetails.add(pokemonDetail);
          }
        }

        return pokemonDetails;
      } else {
        print('Error HTTP (región): ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Error al obtener los Pokémon de la región: $e');
      return [];
    }
  }

  Future<Map<String, dynamic>?> getPokemonDetails(String pokemonName) async {
    try {
      final response = await http.get(
        Uri.parse('${urlAPI}pokemon/$pokemonName/'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        actualQueue = actualQueue++;
        final data = jsonDecode(response.body);

        // Crear un Map con los datos requeridos
        final Map<String, dynamic> pokemonInfo = {
          'number': data['id'],
          'name': data['name'],
          'weight': data['weight'],
          'height': data['height'],
          'sprites': [
            data['sprites']['front_default'],
            data['sprites']['back_default'],
            data['sprites']['front_shiny']
          ],
          'moves': List<String>.from(
              data['moves'].map((typeInfo) => typeInfo['move']['name'])),
          'types': List<String>.from(
              data['types'].map((typeInfo) => typeInfo['type']['name'])),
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

  Future<List<Map<String, String>>> getPokemonEvolutions(
      String namePokemon) async {
    try {
      // Llamada al endpoint pokemon-species para región y cadena de evolución
      final speciesResponse = await http.get(
        Uri.parse('${urlAPI}pokemon-species/$namePokemon/'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json'
        },
      );

      if (speciesResponse.statusCode == 200) {
        final speciesData = jsonDecode(speciesResponse.body);

        // Extraer URL de la cadena de evolución (si existe)
        String evolutionUrl = speciesData['evolution_chain']?['url'] ?? '';

        final response = await http.get(Uri.parse(evolutionUrl));

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);

          // Procesar la cadena de evolución como antes
          final List<Map<String, String>> evolutions = [];
          final chain = data['chain'];

          void extractEvolutions(Map<String, dynamic> node) {
            String evolutionName = node['species']['name'];
            for (final pokemon in pokemonsInfoStatic) {
              if (pokemon['name'] == evolutionName) {
                String evolutionSprite = pokemon['front_sprite'];
                evolutions
                    .add({'name': evolutionName, 'sprite': evolutionSprite});
              }
            }
            if (node['evolves_to'] != null && node['evolves_to'].isNotEmpty) {
              for (var nextEvolution in node['evolves_to']) {
                extractEvolutions(nextEvolution);
              }
            }
          }

          extractEvolutions(chain);

          return evolutions;
        } else {
          return [];
        }
      } else {
        return [];
      }
    } catch (e) {
      print('Error al obtener evoluciones desde URL: $e');
      return [];
    }
  }
}

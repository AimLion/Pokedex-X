import 'package:flutter/material.dart';
import 'package:pokedex_x/auth/login_view.dart';
import 'package:pokedex_x/global_resources.dart';
import 'package:pokedex_x/views/dashboard_view.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    precargarDatos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator() // Muestra un indicador de carga
            : TextButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const Login()),
                ),
                child: const Text("Its Splash. Go to Login"),
              ),
      ),
    );
  }

  // Función para cargar todos los Pokémon
  void precargarDatos() async {
    String urlAPI = 'https://pokeapi.co/api/v2/';
    setState(() {
      isLoading = true;
    });

    try {// Llamada a todos los Pokémon
      final response = await http.get(
        // URL PRUEBA
        Uri.parse('${urlAPI}pokemon?limit=20&offset=0'),
        // URL FINAL
        // Uri.parse('${urlAPI}pokemon?limit=1024&offset=0'),
        headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        for (var pokemon in data['results']) {
          // print('Cargando pokemon: ${pokemon['name']}');
          String name = pokemon['name'];
          String url = pokemon['url'];

          // Llamada al endpoint pokemon-species para región y cadena de evolución
          final speciesResponse = await http.get(
            Uri.parse('${urlAPI}pokemon-species/$name/'),
            headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
          );

          if (speciesResponse.statusCode == 200) {
            final speciesData = jsonDecode(speciesResponse.body);

            // Extraer región
            final region = speciesData['pokedex_numbers'].map((pokedex) => pokedex['pokedex']['name']);

            // Extraer URL de la cadena de evolución (si existe)
            String evolutionUrl = speciesData['evolution_chain']?['url'] ?? '';

            // Extraer tipos
            final pokemonResponse = await http.get(Uri.parse(url));
            final pokemonData = jsonDecode(pokemonResponse.body);
            String frontSprite = pokemonData['sprites']['front_default'];
            List types = (pokemonData['types'] as List)
                .map((type) => type['type']['name'])
                .toList();

            print(name);

            // Guardar en la lista global
            pokemonsInfoStatic.add({
              'name': name,
              'url': url,
              'regions': region,
              'types': types,
              'evolution_url': evolutionUrl, // Guardar la URL
              'front_sprite': frontSprite,
            });
          }
        }
      }
    } catch (e) {
      print('Error al precargar datos: $e');
    }

    setState(() {
      isLoading = false;
    });

    checkLoginStatus();
  }

  // Función para verificar el inicio de sesión
  void checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? namePokemon = prefs.getString('namePokemon');

    if (namePokemon != null) {
      // Si hay token, redirigir al dashboard
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DashboardView()),
      );
    } else {
      // Si no hay token, redirigir al login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Login()),
      );
    }
  }
}

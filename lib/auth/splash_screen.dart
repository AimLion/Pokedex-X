import 'package:flutter/material.dart';
import 'package:pokedex_x/auth/login_view.dart';
import 'package:pokedex_x/database/pokemon_dao.dart';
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
  late PokemonDAO _pokemonDAO;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _pokemonDAO = PokemonDAO(); // Inicializa el DAO
    precargarDatosYNavegar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _isLoading ? const CircularProgressIndicator() : TextButton(
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const Login()),
          ),
          child: const Text("Its Splash. Go to Login"),
        ),
      ),
    );
  }

  /// Función para verificar la BD, cargar si es necesario y LUEGO navegar.
  void precargarDatosYNavegar() async {
    String urlAPI = 'https://pokeapi.co/api/v2/';

    try {
      int count = await _pokemonDAO.getPokemonCount();

      if (count < 1000) {
        print('Base de datos vacía o incompleta. Iniciando descarga masiva...');

        // 1. Obtener la lista COMPLETA
        final response = await http.get(
          Uri.parse('${urlAPI}pokemon?limit=1025&offset=0'),
          headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
        );

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          List<dynamic> results = data['results'];

          // Procesar uno por uno.
          for (int i = 0; i < results.length; i++) {
            var pokemonSummary = results[i];
            String url = pokemonSummary['url'];

            // 2. Obtener los datos completos de ESE Pokémon. Esta es la ÚNICA llamada extra que necesitamos.
            final pokemonResponse = await http.get(Uri.parse(url));

            if (pokemonResponse.statusCode == 200) {
              final pokemonData = jsonDecode(pokemonResponse.body);

              String speciesUrl = pokemonData['species']?['url'] ?? '';
              String regionName = 'unknown'; // Valor por defecto

              if (speciesUrl.isNotEmpty) {
                final speciesResponse = await http.get(Uri.parse(speciesUrl));
                if (speciesResponse.statusCode == 200) {
                  final speciesData = jsonDecode(speciesResponse.body);
                  // Extraemos el nombre de la generación (ej: "generation-i")
                  regionName = speciesData['generation']?['name'] ?? 'unknown';
                }
              }

              // 3. Usar nuestro brillante DAO para insertar todo.
              await _pokemonDAO.insertPokemonWithDetails(pokemonData, regionName);
              print('Pokemon ${pokemonData['name']} (ID: ${pokemonData['id']}) (Región: $regionName) ingresado a la BD.');
            } else {
              print('Error al descargar ${pokemonSummary['name']}: ${pokemonResponse.statusCode}');
            }
          }
          print('Descarga masiva completada.');
        } else {
          print('Error al obtener la lista de Pokémon: ${response.statusCode}');
        }
      } else {
        print(
          'La base de datos ya está poblada con $count Pokémon. Saltando descarga.',
        );
      }
    } catch (e) {
      print('Error catastrófico durante la precarga de datos: $e');
    }

    if (mounted) {
      // Comprobación de seguridad básica
      setState(() {
        _isLoading = false;
      });
      checkLoginStatus();
    }
  }

  // Función para verificar el inicio de sesión
  void checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? namePokemon = prefs.getString('namePokemon');

    // Si hay token, redirigir al dashboard, si no, redirigir al login
    Navigator.pushReplacement(context, 
      MaterialPageRoute(
        builder: (context) => namePokemon != null? DashboardView() : Login()
        )
    );
  }
}

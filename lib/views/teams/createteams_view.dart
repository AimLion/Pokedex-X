import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert'; // Para convertir entre JSON y Map
import 'package:pokedex_x/global_resources.dart';

class CreateteamsView extends StatefulWidget {
  const CreateteamsView({super.key});

  @override
  State<CreateteamsView> createState() => _CreateteamsViewState();
}

class _CreateteamsViewState extends State<CreateteamsView> {
  List<Map<String, dynamic>> displayedPokemons = [];
  final List<Map<String, dynamic>> selectedPokemons = [];

  @override
  void initState() {
    super.initState();
    displayedPokemons =
        List.from(pokemonsInfoStatic); // Mostrar todos los Pokémon inicialmente
  }

  void filterPokemons(String query) {
    setState(() {
      if (query.isEmpty) {
        displayedPokemons = List.from(pokemonsInfoStatic);
      } else {
        displayedPokemons = pokemonsInfoStatic
            .where((pokemon) =>
                pokemon['name'].toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void togglePokemonSelection(Map<String, dynamic> pokemon) {
    setState(() {
      if (selectedPokemons.contains(pokemon)) {
        selectedPokemons.remove(pokemon);
      } else {
        if (selectedPokemons.length < 6) {
          selectedPokemons.add(pokemon);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Solo puedes seleccionar hasta 6 Pokémon.'),
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    });
  }

  Future<void> saveTeamToCache(Map<String, dynamic> newTeam) async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedTeams = prefs.getString('saved_teams');

    // Decodifica los equipos existentes o crea una lista nueva
    List<Map<String, dynamic>> teams = encodedTeams != null
        ? List<Map<String, dynamic>>.from(jsonDecode(encodedTeams))
        : [];

    // Asegúrate de agregar datos serializables
    teams.add({
      'name': newTeam['name'],
      'pokemons': newTeam['pokemons']
          .map((pokemon) => {
                'name': pokemon['name'],
                'sprite':
                    pokemon['front_sprite'], // Cambia "front_sprite" a "sprite"
              })
          .toList(),
    });

    // Guarda los equipos en SharedPreferences
    await prefs.setString('saved_teams', jsonEncode(teams));
  }

  void saveTeam() async {
    if (teamNameController.text.isEmpty || selectedPokemons.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes asignar un nombre y seleccionar 6 Pokémon.'),
        ),
      );
      return;
    }

    final newTeam = {
      'name': teamNameController.text,
      'pokemons': selectedPokemons,
    };

    await saveTeamToCache(newTeam);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Equipo guardado correctamente.'),
      ),
    );

    Navigator.pop(context, newTeam);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crear Equipo Pokémon'),
        centerTitle: true,
      ),
      body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Campo de nombre del equipo
              TextField(
                controller: teamNameController,
                decoration: const InputDecoration(
                  labelText: 'Nombre del Equipo',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              // Barra de búsqueda
              TextField(
                controller: searchController,
                onChanged: filterPokemons,
                decoration: const InputDecoration(
                  labelText: 'Buscar Pokémon',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              // Lista de Pokémon disponibles con selección visual
              const Text(
                'Seleccionar Pokémon (6 máximo):',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              SizedBox(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 1,
                  ),
                  itemCount: displayedPokemons.length,
                  itemBuilder: (context, index) {
                    final pokemon = displayedPokemons[index];
                    return GestureDetector(
                      onTap: () {
                        togglePokemonSelection(pokemon);
                      },
                      child: Stack(
                        children: [
                          Card(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            child: Container(
                              width: double
                                  .infinity, // Asegura que el Card ocupe todo el espacio
                              height: double
                                  .infinity, // Asegura que el Card ocupe todo el espacio
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.network(
                                    pokemon['front_sprite'],
                                    width: 60,
                                    height: 60,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    pokemon['name'],
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (selectedPokemons.contains(pokemon))
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.6),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.catching_pokemon,
                                  color: Colors.white,
                                  size: 40,
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              // Botón de guardar equipo
              ElevatedButton(
                onPressed: saveTeam,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Center(
                  child: Text(
                    'Guardar Equipo',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ))),
    );
  }
}

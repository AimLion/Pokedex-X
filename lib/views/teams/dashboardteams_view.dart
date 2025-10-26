import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:pokedex_x/components/TeamDetails_Card.dart';
import 'package:pokedex_x/global_resources.dart';
import 'package:pokedex_x/views/teams/createteams_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashboardteamsView extends StatefulWidget {
  const DashboardteamsView({super.key});

  @override
  State<DashboardteamsView> createState() => _DashboardteamsViewState();
}

class _DashboardteamsViewState extends State<DashboardteamsView> {
  final List<Map<String, dynamic>> teams = [];
  final List<Map<String, dynamic>> selectedPokemons = [];

  @override
  void initState() {
    super.initState();
    loadTeamsFromCache();
  }

  Future<void> loadTeamsFromCache() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedTeams = prefs.getString('saved_teams');

    if (encodedTeams != null) {
      try {
        final List<dynamic> decodedTeams = jsonDecode(encodedTeams);
        setState(() {
          teams.clear(); // Limpia la lista actual
          teams.addAll(
            decodedTeams.map((team) {
              return {
                'name': team['name'],
                'pokemons': (team['pokemons'] as List).map((pokemon) {
                  return {
                    'name': pokemon['name'],
                    'sprite': pokemon[
                        'sprite'], // Asegúrate de usar la clave correcta
                  };
                }).toList(),
              };
            }).toList(),
          );
        });
      } catch (e) {
        print('Error al cargar equipos: $e');
      }
    }
  }

  Future<void> deleteTeam(int index) async {
    setState(() {
      teams.removeAt(index);
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('saved_teams', jsonEncode(teams));
  }

  void saveTeam({Map<String, dynamic>? existingTeam}) async {
    if (teamNameController.text.isEmpty || selectedPokemons.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes asignar un nombre y seleccionar 6 Pokémon.'),
        ),
      );
      return;
    }

    final updatedTeam = {
      'name': teamNameController.text,
      'pokemons': selectedPokemons,
    };

    if (existingTeam != null) {
      // Caso: Actualizar un equipo existente
      final existingIndex = teams.indexWhere(
        (team) => team['name'] == existingTeam['name'],
      );

      if (existingIndex != -1) {
        teams[existingIndex] = updatedTeam;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Equipo actualizado correctamente.'),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('El equipo no existe para ser actualizado.'),
          ),
        );
        return;
      }
    } else {
      // Caso: Guardar un nuevo equipo
      teams.add(updatedTeam);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Equipo guardado correctamente.'),
        ),
      );
    }

    // Guardar en caché o base de datos local
    await saveTeamToCache(updatedTeam);

    // Cerrar el modal y devolver el equipo actualizado
    Navigator.pop(context, updatedTeam);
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

  void editTeam(int index) {
    final team = teams[index];
    final TextEditingController nameController =
        TextEditingController(text: team['name']);
    List<Map<String, dynamic>> selectedPokemons = team['pokemons']
        .map((pokemon) => Map<String, dynamic>.from(pokemon))
        .toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            // Función para alternar selección de un Pokémon
            void togglePokemonSelection(Map<String, dynamic> pokemon) {
              setModalState(() {
                final isSelected = selectedPokemons.any(
                  (selected) => selected['name'] == pokemon['name'],
                );

                if (isSelected) {
                  selectedPokemons.removeWhere(
                    (selected) => selected['name'] == pokemon['name'],
                  );
                } else if (selectedPokemons.length < 6) {
                  selectedPokemons.add(pokemon);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Solo puedes seleccionar hasta 6 Pokémon.'),
                    ),
                  );
                }
              });
            }

            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Campo para editar el nombre del equipo
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Nombre del Equipo',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // GridView de Pokémon disponibles
                  const Text(
                    'Seleccionar Pokémon (6 máximo):',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 300,
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                        childAspectRatio: 1,
                      ),
                      itemCount: pokemonsInfoStatic.length,
                      itemBuilder: (context, index) {
                        final pokemon = pokemonsInfoStatic[index];
                        final isSelected = selectedPokemons.any(
                          (selected) => selected['name'] == pokemon['name'],
                        );

                        return GestureDetector(
                          onTap: () => togglePokemonSelection(pokemon),
                          child: Stack(
                            children: [
                              Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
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
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              if (isSelected)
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
                  // Botón de guardar cambios
                  ElevatedButton(
                    onPressed: () {
                      if (selectedPokemons.length != 6) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Selecciona exactamente 6 Pokémon.'),
                          ),
                        );
                        return;
                      }
                      saveTeam(existingTeam: {
                        'name': nameController.text,
                        'pokemons': selectedPokemons,
                      });

                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        'Guardar Cambios',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text('Equipos de Pokemons'),
      ),
      body: Column(
        children: [
          // Botón para crear equipo
          Container(
            margin: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              onPressed: () async {
                final newTeam = await Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const CreateteamsView()),
                );
                if (newTeam != null) {
                  setState(() {
                    teams.add(newTeam); // Actualiza directamente la lista local
                  });
                  // Guarda en caché el nuevo equipo
                  final prefs = await SharedPreferences.getInstance();
                  final String? encodedTeams = prefs.getString('saved_teams');

                  List<Map<String, dynamic>> teamsCache = encodedTeams != null
                      ? List<Map<String, dynamic>>.from(
                          jsonDecode(encodedTeams))
                      : [];

                  teamsCache.add(newTeam);
                  await prefs.setString('saved_teams', jsonEncode(teamsCache));
                }
              },
              icon: const Icon(Icons.add),
              label: const Text("Crear Nuevo Equipo"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          // Lista de equipos creados
          Expanded(
            child: teams.isEmpty
                ? const Center(
                    child: Text("No hay equipos creados.",
                        style: TextStyle(fontSize: 16)),
                  )
                : ListView.builder(
                    itemCount: teams.length,
                    itemBuilder: (context, index) {
                      final team = teams[index];
                      return Dismissible(
                        key: ValueKey(team['name']),
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.only(left: 20),
                          child: const Icon(
                            Icons.delete,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        secondaryBackground: Container(
                          color: Colors.green,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(
                            Icons.edit,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        confirmDismiss: (direction) async {
                          if (direction == DismissDirection.startToEnd) {
                            // Acción al deslizar hacia la derecha (borrar)
                            deleteTeam(index);
                            return true; // Permite que el Dismissible elimine el equipo
                          } else if (direction == DismissDirection.endToStart) {
                            // Acción al deslizar hacia la izquierda (editar)
                            editTeam(index);
                            return false; // Evita que el Dismissible elimine el equipo
                          }
                          return false;
                        },
                        child: TeamCard(
                          teamName: team['name'],
                          pokemons: team['pokemons'],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

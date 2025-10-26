import 'package:flutter/material.dart';
import 'package:pokedex_x/global_resources.dart';
import 'package:pokedex_x/network/pokedex_services.dart';

class IndividualView extends StatefulWidget {
  final String namePokemon;
  const IndividualView({required this.namePokemon, super.key});

  @override
  State<IndividualView> createState() => _IndividualViewState();
}

class _IndividualViewState extends State<IndividualView> {
  @override
  void initState() {
    super.initState();
    loadPokemonDetails(widget.namePokemon);
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const Center(child: CircularProgressIndicator())
        : Scaffold(
            backgroundColor:
                getTypeColor(pokemonInfo['types'][0]).withValues(alpha: 0.7),
            appBar: AppBar(
              backgroundColor: Colors.red,
              title: Text('#${pokemonInfo['number']} ${pokemonInfo['name']}'),
              centerTitle: true,
            ),
            body: Column(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Fondo del Sprite principal
                      Container(
                        padding: const EdgeInsets.all(6),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Stack(alignment: Alignment.center, children: [
                              Image.asset(
                                  'assets/icons/${pokemonInfo['types'][0]}_medium.png'),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  IconButton(
                                      onPressed: () {
                                        if (pokemonSprite != 0) {
                                          pokemonSprite--;
                                        }
                                        setState(() {});
                                      },
                                      icon: const Icon(Icons.arrow_back_ios)),
                                  Image.network(
                                    pokemonInfo['sprites'][pokemonSprite],
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        if (pokemonSprite != 2) {
                                          pokemonSprite++;
                                        }
                                        setState(() {});
                                      },
                                      icon:
                                          const Icon(Icons.arrow_forward_ios)),
                                ],
                              ),
                            ]),
                            Text(
                              pokemonInfo['name'],
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: pokemonInfo['types']
                                  .map<Widget>((type) => Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4.0),
                                        child: Chip(
                                          label: Text(
                                            type,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          backgroundColor: getTypeColor(type),
                                        ),
                                      ))
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                      // Detalles básicos del Pokémon
                      Container(
                        padding: const EdgeInsets.fromLTRB(6, 0, 6, 0),
                        margin: const EdgeInsets.all(4),
                        child: Card(
                            child: Column(
                          children: [
                            // DETALLES
                            Text(
                              'Detalles',
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Chip(
                                  label: Text(
                                    'Peso: ${pokemonInfo['weight'] / 10} kg',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  backgroundColor:
                                      getTypeColor(pokemonInfo['types'][0]),
                                ),
                                Chip(
                                  label: Text(
                                    'Altura: ${pokemonInfo['height'] / 10} m',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  backgroundColor:
                                      getTypeColor(pokemonInfo['types'][0]),
                                ),
                              ],
                            ),
                            // MOVIMIENTOS
                            Text(
                              'Movimientos',
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            SizedBox(
                              height: 50,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: pokemonInfo['moves'].length,
                                itemBuilder: (context, index) {
                                  return Container(
                                    margin: const EdgeInsets.only(
                                        right: 2, left: 4),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6.0,
                                      // vertical: 4.0,
                                    ),
                                    decoration: BoxDecoration(
                                      color:
                                          getTypeColor(pokemonInfo['types'][0])
                                              .withValues(alpha: 0.7),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Center(
                                      child: Text(
                                        pokemonInfo['moves'][index],
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            // EVOLUCIONES
                            Text(
                              'Evoluciones',
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            SizedBox(
                              height: 100,
                              child: isLoadingEvolution
                                  ? const Center(
                                      child: CircularProgressIndicator())
                                  : ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: pokemonEvolution.length,
                                      itemBuilder: (context, index) {
                                        final evolution =
                                            pokemonEvolution[index];
                                        return GestureDetector(
                                            onTap: () {
                                              if (evolution['name'] !=
                                                  pokemonInfo['name']) {
                                                pokemonSprite = 0;
                                                Navigator.pushReplacement(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          IndividualView(
                                                              namePokemon:
                                                                  evolution[
                                                                      'name'])),
                                                );
                                              } else {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                        "Ya te encuentras aquí"),
                                                    duration:
                                                        Duration(seconds: 3),
                                                  ),
                                                );
                                              }
                                            },
                                            child: Container(
                                              margin: const EdgeInsets.only(
                                                  right: 6.0, left: 4),
                                              child: Column(
                                                children: [
                                                  Image.network(
                                                      evolution['sprite'],
                                                      height: 60),
                                                  Text(
                                                    evolution['name'],
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ],
                                              ),
                                            ));
                                      },
                                    ),
                            ),
                          ],
                        )),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
  }

  // Función para cargar todos los Pokémon
  void loadPokemonDetails(String namePokemon) async {
    setState(() {
      isLoading = true;
      isLoadingEvolution = true;
    });
    pokemonInfo = (await PokedexServices().getPokemonDetails(namePokemon))!;
    pokemonEvolution =
        await PokedexServices().getPokemonEvolutions(namePokemon);
    setState(() {
      isLoading = false;
      isLoadingEvolution = false;
    });
  }
}

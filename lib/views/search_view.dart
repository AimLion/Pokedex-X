import 'package:flutter/material.dart';
import 'package:pokedex_x/global_resources.dart';
import 'package:pokedex_x/views/pokemon_view.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  @override
  void initState() {
    super.initState();

    filterPokemon();
  }

  @override
  Widget build(BuildContext context) {
    double widthContext = MediaQuery.of(context).size.width;
    // double heightContext = MediaQuery.of(context).size.height;
    int countRegionCard = widthContext ~/ 100;
    // bool regionAxis = false;
    // setState(() {
    //   regionAxis = heightContext > widthContext;
    // });

    return Scaffold(
      backgroundColor: Colors.green[100],
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("Busqueda de Pokemon"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          spacing: 4,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            TextField(
                decoration: InputDecoration(
                  hintText: 'Buscar por nombre...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none),
                  filled: true,
                  fillColor: Colors.white,
                ),
                onChanged: (query) {
                  setState(() => searchQuery = query);
                  filterPokemon();
                }),
            const SizedBox(height: 4),
            // Regions Section
            const Text(
              'Regiones',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: isLoading
                  ? const CircularProgressIndicator()
                  : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: regions.length,
                      itemBuilder: (context, index) {
                        final region = regions[index];
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedRegion = region['name'];
                              setState(() => selectedRegion = region['name']);
                              filterPokemon();
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: Chip(
                                label: Text(region['name']),
                                backgroundColor:
                                    selectedRegion == region['name']
                                        ? Colors.blue
                                        : Colors.blue[100],
                                labelStyle: TextStyle(
                                  color: selectedRegion == region['name']
                                      ? Colors.white
                                      : Colors.blue[800],
                                )),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 4),
            // Pokémon Types Section
            const Text(
              'Tipos de Pokémon',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              flex: 2,
              child: isLoading
                  ? const CircularProgressIndicator()
                  : GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: countRegionCard,
                        crossAxisSpacing: 6,
                        mainAxisSpacing: 6,
                      ),
                      itemCount: pokemonTypes.length,
                      itemBuilder: (context, index) {
                        String pokemontype = pokemonTypes[index];
                        Color colortype = getTypeColor(pokemontype);
                        return GestureDetector(
                          onTap: () {
                            setState(() => selectedType = pokemontype);
                            filterPokemon();
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: selectedType == pokemontype
                                  ? colortype.withValues(alpha: 0.9)
                                  : colortype.withValues(alpha: 0.5),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/icons/${pokemontype.toLowerCase()}_small.png',
                                  height: 40,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  pokemontype,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 4),
            // Result
            const Text(
              'Results',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              flex: 7,
              child: Card(
                margin: const EdgeInsets.all(4),
                child: isLoadingSearch
                    ? const Center(child: CircularProgressIndicator())
                    : filteredPokemon.isEmpty
                        ? const Center(child: Text('Nothing to show'))
                        : ListView.builder(
                            itemCount: filteredPokemon.length,
                            itemBuilder: (context, index) {
                              final pokemon = filteredPokemon[index];
                              return ListTile(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => IndividualView(
                                          namePokemon: pokemon['name'])),
                                ),
                                title: Text(pokemon['name']),
                                leading: Image.network(pokemon['front_sprite']),
                                subtitle: Text(
                                  pokemon['types'].join(', '),
                                ),
                              );
                            },
                          ),
              ),
            )
          ],
        ),
      ),
    );
  }

  // Función para filtrar los Pokémon
  void filterPokemon() {
    setState(() {
      filteredPokemon = pokemonsInfoStatic.where((pokemon) {
        final matchesText = searchQuery.isEmpty ||
            pokemon['name'].toLowerCase().contains(searchQuery.toLowerCase());
        final matchesRegion = selectedRegion.isEmpty ||
            pokemon['regions'].contains(selectedRegion);
        final matchesType =
            selectedType.isEmpty || pokemon['types'].contains(selectedType);
        return matchesText && matchesRegion && matchesType;
      }).toList();
    });
  }
}

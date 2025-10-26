import 'package:flutter/material.dart';
import 'package:pokedex_x/global_resources.dart';
import 'package:pokedex_x/components/pokemonlist_card.dart';

class RegionlistView extends StatefulWidget {
  final int idRegion;
  final String nameRegion;

  const RegionlistView(
      {super.key, required this.idRegion, required this.nameRegion});

  @override
  State<RegionlistView> createState() => _RegionlistViewState();
}

class _RegionlistViewState extends State<RegionlistView> {
  @override
  void initState() {
    super.initState();

    getListPokemons();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text('Pokemon de ${widget.nameRegion}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: pokemonNames.length,
                itemBuilder: (context, index) {
                  final pokemon = pokemonNames[index];
                  return PokemonListCard(
                    name: pokemon['name'],
                    spriteUrl: pokemon['front_sprite'],
                    types: List<String>.from(pokemon['types']),
                  );
                },
              ),
      ),
    );
  }

  void getListPokemons() async {
    setState(() {
      isLoading = true;
    });
    pokemonNames = pokemonsInfoStatic.where((pokemon) {
      return pokemon['regions'].contains(widget.nameRegion);
    }).toList();
    setState(() {
      isLoading = false;
    });
  }
}

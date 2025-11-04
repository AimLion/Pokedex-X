import 'package:flutter/material.dart';
import 'package:pokedex_x/global_resources.dart';
import 'package:pokedex_x/components/pokemonlist_card.dart';
import 'package:pokedex_x/database/pokemon_dao.dart';
import 'package:pokedex_x/models/pokemon_model.dart';

class RegionlistView extends StatefulWidget {
  final int idRegion;
  final String nameRegion;

  const RegionlistView({super.key, required this.idRegion, required this.nameRegion});

  @override
  State<RegionlistView> createState() => _RegionlistViewState();
}

class _RegionlistViewState extends State<RegionlistView> {
  // Inicializamos el DAO y el Future
  late PokemonDAO _pokemonDAO;
  late Future<List<Pokemon>> _pokemonsFuture;

  @override
  void initState() {
    super.initState();

    _pokemonDAO = PokemonDAO();
    _pokemonsFuture = _pokemonDAO.getPokemonsByRegion(widget.nameRegion);
    getListPokemons();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text('Pokemon de ${widget.nameRegion[0].toUpperCase() + widget.nameRegion.substring(1)}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: FutureBuilder<List<Pokemon>>( // <--- ¡AQUÍ ESTÁ LA MAGIA!
          future: _pokemonsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());

            } else if (snapshot.hasError) {
              return Center(child: Text('Error al cargar pokemons: ${snapshot.error}'));

            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('No hay Pokémon registrados en la Pokedex.'));

            } else {
              final List<Pokemon> pokemons = snapshot.data!;
              
              return ListView.builder(
                itemCount: pokemons.length,
                itemBuilder: (context, index) {
                  final Pokemon pokemon = pokemons[index];
                  return PokemonListCard(
                    name: pokemon.name,
                    spriteUrl: pokemon.imageUrl,
                    types: ['normal'], //Valor provisional
                  );
                },
              );
            }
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

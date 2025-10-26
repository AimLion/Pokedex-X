import 'package:flutter/material.dart';

// GLOBAL
bool isLoading = false;
List<Map<String, dynamic>> regions = [];
List<Map<String, dynamic>> pokemonsInfoStatic = [];

Color getTypeColor(String type) {
  switch (type.toLowerCase()) {
    case 'fire':
      return Colors.redAccent;
    case 'normal':
      return Colors.grey;
    case 'water':
      return Colors.blueAccent;
    case 'grass':
      return Colors.green;
    case 'electric':
      return Colors.yellow;
    case 'psychic':
      return Colors.purple;
    case 'ice':
      return Colors.lightBlueAccent;
    case 'dragon':
      return Colors.indigoAccent;
    case 'dark':
      return Colors.black87;
    case 'fairy':
      return Colors.pinkAccent;
    case 'fighting':
      return Colors.orangeAccent;
    case 'poison':
      return Colors.purpleAccent;
    case 'ground':
      return Colors.brown;
    case 'flying':
      return Colors.lightBlue;
    case 'bug':
      return Colors.lightGreen;
    case 'rock':
      return Colors.grey;
    case 'ghost':
      return Colors.deepPurple;
    case 'steel':
      return Colors.blueGrey;
    default:
      return Colors.white;
  }
}

// AUTH
bool isReady = false;
TextEditingController numberController = TextEditingController();
TextEditingController nameController = TextEditingController();

InputDecoration formsAUTH(bool password) {
  return InputDecoration(
    filled: true,
    fillColor: Colors.white.withValues(alpha: 0.8),
    hintText: !password ? 'Número del Pokémon' : 'Nombre del Pokemon',
    prefixIcon: Icon(!password ? Icons.numbers : Icons.lock, color: Colors.red),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide.none,
    ),
  );
}

// DASHBOARD
List<String> pokemonsRegion = [];
List<Map<String, dynamic>> regionsStatic = [
  {"name": "national", "url": "https://pokeapi.co/api/v2/pokedex/1/"},
  {"name": "kanto", "url": "https://pokeapi.co/api/v2/pokedex/2/"},
  {"name": "original-johto", "url": "https://pokeapi.co/api/v2/pokedex/3/"},
  {"name": "hoenn", "url": "https://pokeapi.co/api/v2/pokedex/4/"},
  {"name": "original-sinnoh", "url": "https://pokeapi.co/api/v2/pokedex/5/"},
  {"name": "extended-sinnoh", "url": "https://pokeapi.co/api/v2/pokedex/6/"},
  {"name": "original-unova", "url": "https://pokeapi.co/api/v2/pokedex/8/"},
  {"name": "conquest-gallery", "url": "https://pokeapi.co/api/v2/pokedex/11/"},
  {"name": "kalos-central", "url": "https://pokeapi.co/api/v2/pokedex/12/"},
  {"name": "kalos-coastal", "url": "https://pokeapi.co/api/v2/pokedex/13/"},
  {"name": "kalos-mountain", "url": "https://pokeapi.co/api/v2/pokedex/14/"},
  {"name": "original-alola", "url": "https://pokeapi.co/api/v2/pokedex/16/"},
  {"name": "original-melemele", "url": "https://pokeapi.co/api/v2/pokedex/17/"},
  {"name": "original-akala", "url": "https://pokeapi.co/api/v2/pokedex/18/"},
  {"name": "original-ulaula", "url": "https://pokeapi.co/api/v2/pokedex/19/"},
  {"name": "original-poni", "url": "https://pokeapi.co/api/v2/pokedex/20/"},
  {"name": "letsgo-kanto", "url": "https://pokeapi.co/api/v2/pokedex/26/"},
  {"name": "galar", "url": "https://pokeapi.co/api/v2/pokedex/27/"},
  {"name": "isle-of-armor", "url": "https://pokeapi.co/api/v2/pokedex/28/"},
  {"name": "crown-tundra", "url": "https://pokeapi.co/api/v2/pokedex/29/"},
  {"name": "hisui", "url": "https://pokeapi.co/api/v2/pokedex/30/"},
  {"name": "paldea", "url": "https://pokeapi.co/api/v2/pokedex/31/"},
  {"name": "kitakami", "url": "https://pokeapi.co/api/v2/pokedex/32/"},
  {"name": "blueberry", "url": "https://pokeapi.co/api/v2/pokedex/33/"}
];

// INDIVIDUAL
int pokemonSprite = 0;
bool isLoadingEvolution = false;
List<Map<String, dynamic>> pokemonEvolution = [];
Map<String, dynamic> pokemonInfo = {};

// REGION
int totalQueue = 0;
int actualQueue = 0;
List<Map<String, dynamic>> pokemonNames = [];

// SEARCH
// BACKGROUND #b8d9e8
bool isLoadingSearch = false;
String searchQuery = '';
String selectedRegion = 'national';
String selectedType = '';
List<Map<String, dynamic>> filteredPokemon = [];
List<String> regionsName = [];
List<String> pokemonTypes = [
  'bug',
  'dark',
  'dragon',
  'electric',
  'fairy',
  'fighting',
  'fire',
  'flying',
  'ghost',
  'grass',
  'ground',
  'ice',
  'normal',
  'poison',
  'psychic',
  'rock',
  'steel',
  'water'
];

// TEAMS
bool isLoadingImage = false;
final TextEditingController teamNameController = TextEditingController();
final TextEditingController searchController = TextEditingController();

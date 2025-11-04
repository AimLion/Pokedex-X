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
  {"name": "National", "url": "https://pokeapi.co/api/v2/pokedex/1/"},
  {"name": "Kanto", "url": "https://pokeapi.co/api/v2/pokedex/2/"},
  {"name": "Original Johto", "url": "https://pokeapi.co/api/v2/pokedex/3/"},
  {"name": "Hoenn", "url": "https://pokeapi.co/api/v2/pokedex/4/"},
  {"name": "Original Sinnoh", "url": "https://pokeapi.co/api/v2/pokedex/5/"},
  {"name": "Extended Sinnoh", "url": "https://pokeapi.co/api/v2/pokedex/6/"},
  {"name": "Original Unova", "url": "https://pokeapi.co/api/v2/pokedex/8/"},
  {"name": "Conquest Gallery", "url": "https://pokeapi.co/api/v2/pokedex/11/"},
  {"name": "Kalos Central", "url": "https://pokeapi.co/api/v2/pokedex/12/"},
  {"name": "Kalos Coastal", "url": "https://pokeapi.co/api/v2/pokedex/13/"},
  {"name": "Kalos Mountain", "url": "https://pokeapi.co/api/v2/pokedex/14/"},
  {"name": "Original Alola", "url": "https://pokeapi.co/api/v2/pokedex/16/"},
  {"name": "Original Melemele", "url": "https://pokeapi.co/api/v2/pokedex/17/"},
  {"name": "Original Akala", "url": "https://pokeapi.co/api/v2/pokedex/18/"},
  {"name": "Original Ulaula", "url": "https://pokeapi.co/api/v2/pokedex/19/"},
  {"name": "Original Poni", "url": "https://pokeapi.co/api/v2/pokedex/20/"},
  {"name": "Letsgo Kanto", "url": "https://pokeapi.co/api/v2/pokedex/26/"},
  {"name": "Galar", "url": "https://pokeapi.co/api/v2/pokedex/27/"},
  {"name": "Isle of Armor", "url": "https://pokeapi.co/api/v2/pokedex/28/"},
  {"name": "Crown Tundra", "url": "https://pokeapi.co/api/v2/pokedex/29/"},
  {"name": "Hisui", "url": "https://pokeapi.co/api/v2/pokedex/30/"},
  {"name": "Paldea", "url": "https://pokeapi.co/api/v2/pokedex/31/"},
  {"name": "Kitakami", "url": "https://pokeapi.co/api/v2/pokedex/32/"},
  {"name": "Blueberry", "url": "https://pokeapi.co/api/v2/pokedex/33/"}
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

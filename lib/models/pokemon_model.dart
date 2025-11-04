// Modelo para los tipos de un Pokémon.
class PokemonType {
  final int id;
  final int pokemonId;
  final String type;

  PokemonType({required this.id, required this.pokemonId, required this.type});

  // Constructor para crear el objeto desde una fila de la BD.
  factory PokemonType.fromMap(Map<String, dynamic> map) {
    return PokemonType(
      id: map['id'],
      pokemonId: map['pokemon_id'],
      type: map['type'],
    );
  }
}

// Modelo principal para el Pokémon.
class Pokemon {
  final int id;
  final String name;
  final double height;
  final double weight;
  final String imageUrl;
  final String evolutionUrl;
  final String region;

  // Lista de modelos relacionados
  List<PokemonType>? types;
  List<String>? moves;

  Pokemon({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
    required this.imageUrl,
    required this.evolutionUrl,
    required this.region,
    this.types,
    this.moves,
  });

  // Método Estático: Convierte una fila de la BD a un objeto Pokemon. Esto es un 'Mapper' crucial.
  factory Pokemon.fromMap(Map<String, dynamic> map) {
    return Pokemon(
      id: map['id'],
      name: map['name'],
      height: (map['height'] as num).toDouble(), // Asegura conversión a double
      weight: (map['weight'] as num).toDouble(), // Asegura conversión a double
      imageUrl: map['imageUrl'],
      evolutionUrl: map['evolutionUrl'],
      region: map['region'] ?? 'unknown',
      // Los tipos y movimientos se cargarán por separado.
    );
  }
}

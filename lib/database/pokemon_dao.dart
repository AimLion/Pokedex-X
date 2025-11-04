import 'package:sqflite/sqflite.dart';
import 'package:pokedex_x/models/pokemon_model.dart';
import 'database_helper.dart';

class PokemonDAO {
  final dbHelper = DatabaseHelper.instance;

  Future<void> insertPokemon(Map<String, dynamic> pokemon) async {
    final db = await dbHelper.database;
    await db.insert('pokemons', pokemon);
  }

  /// Obtiene todos los Pokemon de la BD.
  Future<List<Pokemon>> getAllPokemons() async {
    final db = await dbHelper.database;
    // Hacemos una consulta simple a la tabla principal.
    final List<Map<String, dynamic>> maps = await db.query('pokemons');

    // Conviertimos la lista de Mapas de SQL a una lista de objetos Pokemon.
    List<Pokemon> pokemons = List.generate(maps.length, (i) {
      return Pokemon.fromMap(maps[i]);
    });

    return pokemons;
  }

  /// Obtiene Pokémon filtrados por el nombre de la región.
  /// Traduce el nombre de la UI al nombre de la BD.
  Future<List<Pokemon>> getPokemonsByRegion(String regionName) async {
    final db = await dbHelper.database;

    String dbRegionName;
    switch (regionName.toLowerCase()) {
      case 'kanto':
        dbRegionName = 'generation-i';
        break;
      case 'johto':
        dbRegionName = 'generation-ii';
        break;
      case 'hoenn':
        dbRegionName = 'generation-iii';
        break;
      case 'sinnoh':
        dbRegionName = 'generation-iv';
        break;
      case 'unova':
        dbRegionName = 'generation-v';
        break;
      case 'kalos':
        dbRegionName = 'generation-vi';
        break;
      case 'alola':
        dbRegionName = 'generation-vii';
        break;
      case 'galar':
        dbRegionName = 'generation-viii';
        break;
      case 'paldea':
        dbRegionName = 'generation-ix';
        break;
      default:
        // Región Nacional/desconocida.
        return []; 
    }

    // El diagnóstico filtrado.
    final List<Map<String, dynamic>> maps = await db.query(
      'pokemons',
      where: 'region = ?',
      whereArgs: [dbRegionName],
    );

    // Mapeo a objetos Pokemon.
    return List.generate(maps.length, (i) {
      return Pokemon.fromMap(maps[i]);
    });
  }

  /// Comprueba cuántos Pokemons hay en la BD para que no intentes traerlos todos de nuevo.
  Future<int> getPokemonCount() async {
    final db = await dbHelper.database;
    final result = await db.rawQuery('SELECT COUNT(*) FROM pokemons');
    int? count = Sqflite.firstIntValue(result);
    return count ?? 0;
  }

  /// Inserta un Pokémon con todos sus detalles.
  Future<void> insertPokemonWithDetails(Map<String, dynamic> pokemonData, String region) async {
    final db = await dbHelper.database;

    // Extraer los datos de la API
    final String evolutionUrl = pokemonData['species']?['url'] ?? '';
    final int pokemonId = pokemonData['id'];

    // Datos principales del Pokémon
    Map<String, dynamic> pokemonRow = {
      'id': pokemonId,
      'name': pokemonData['name'] ?? 'unknown',
      'height': (pokemonData['height'] ?? 0) / 10.0, // La API lo da en decímetros
      'weight': (pokemonData['weight'] ?? 0) / 10.0, // La API lo da en hectogramos
      'imageUrl': pokemonData['sprites']?['other']?['official-artwork']?['front_default'] ?? '',
      'evolutionUrl': evolutionUrl,
      'region': region,
    };

    // Extraer tipos
    List<Map<String, dynamic>> typesRows =
      (pokemonData['types'] as List<dynamic>? ?? []).map(
        (typeInfo) => {
          'pokemon_id': pokemonId,
          'type': typeInfo['type']?['name'] ?? 'unknown',
        },
      ).toList();

    // Extraer movimientos
    List<Map<String, dynamic>> movesRows =
      (pokemonData['moves'] as List<dynamic>? ?? []).map(
        (moveInfo) => {
          'pokemon_id': pokemonId,
          'move': moveInfo['move']?['name'] ?? 'unknown',
        },
      ).toList();

    await db.transaction((txn) async {
      await txn.insert('pokemons', pokemonRow, conflictAlgorithm: ConflictAlgorithm.replace);

      // Limpiar tipos y movimientos viejos antes de insertar los nuevos.
      // No queremos duplicados si esto es una actualización.
      await txn.delete('types', where: 'pokemon_id = ?', whereArgs: [pokemonId]);
      await txn.delete('moves', where: 'pokemon_id = ?', whereArgs: [pokemonId]);

      final batch = txn.batch();

      for (final typeRow in typesRows) {
        batch.insert('types', typeRow);
      }
      for (final moveRow in movesRows) {
        batch.insert('moves', moveRow);
      }

      await batch.commit(noResult: true);
    });
  }
}

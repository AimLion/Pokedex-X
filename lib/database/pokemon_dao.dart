import 'package:sqflite/sqflite.dart';
import 'database_helper.dart';

class PokemonDAO {
  final dbHelper = DatabaseHelper.instance;

  Future<void> insertPokemon(Map<String, dynamic> pokemon) async {
    final db = await dbHelper.database;
    await db.insert('pokemons', pokemon);
  }

  Future<List<Map<String, dynamic>>> getAllPokemons() async {
    final db = await dbHelper.database;
    return await db.query('pokemons');
  }
}


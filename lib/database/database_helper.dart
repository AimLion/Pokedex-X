import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('pokemons.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE pokemons (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        region TEXT NOT NULL,
        weight INTEGER,
        height INTEGER,
        pokedex_number INTEGER,
        sprite_front TEXT,
        sprite_back TEXT,
        sprite_shiny TEXT
      );
    ''');
    await db.execute('''
      CREATE TABLE types (
        id INTEGER PRIMARY KEY,
        pokemon_id INTEGER,
        type TEXT NOT NULL,
        FOREIGN KEY (pokemon_id) REFERENCES pokemons (id)
      );
    ''');
    await db.execute('''
      CREATE TABLE moves (
        id INTEGER PRIMARY KEY,
        pokemon_id INTEGER,
        move TEXT NOT NULL,
        FOREIGN KEY (pokemon_id) REFERENCES pokemons (id)
      );
    ''');
    await db.execute('''
      CREATE TABLE evolutions (
        id INTEGER PRIMARY KEY,
        base_pokemon_id INTEGER,
        evolves_to_id INTEGER,
        condition TEXT,
        FOREIGN KEY (base_pokemon_id) REFERENCES pokemons (id),
        FOREIGN KEY (evolves_to_id) REFERENCES pokemons (id)
      );
    ''');
    await db.execute('''
      CREATE TABLE teams (
        id INTEGER PRIMARY KEY,
        team_name TEXT NOT NULL,
        pokemon_slot1 INTEGER,
        pokemon_slot2 INTEGER,
        pokemon_slot3 INTEGER,
        pokemon_slot4 INTEGER,
        pokemon_slot5 INTEGER,
        pokemon_slot6 INTEGER,
        FOREIGN KEY (pokemon_slot1) REFERENCES pokemons (id),
        FOREIGN KEY (pokemon_slot2) REFERENCES pokemons (id),
        FOREIGN KEY (pokemon_slot3) REFERENCES pokemons (id),
        FOREIGN KEY (pokemon_slot4) REFERENCES pokemons (id),
        FOREIGN KEY (pokemon_slot5) REFERENCES pokemons (id),
        FOREIGN KEY (pokemon_slot6) REFERENCES pokemons (id)
      );
    ''');
    // Crea las otras tablas aquí (types, moves, evolutions, teams)
  }
}

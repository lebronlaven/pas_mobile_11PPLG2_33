import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('characters.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2, // ⬅️ VERSION 2
      onCreate: _createDB,
      onUpgrade: _onUpgrade,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY';
    const textType = 'TEXT NOT NULL';

    await db.execute('''
      CREATE TABLE favorites (
        id $idType,
        nameShows $textType,
        urlShows $textType,
        thumbImg $textType,
        colorMain $textType,
      )
    ''');
  }

  // ⬅️ UPGRADE DATABASE
  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('ALTER TABLE favorites ADD COLUMN price REAL');
    }
  }

  // INSERT
  Future<int> insertFavorite(Map<String, dynamic> favorite) async {
    final db = await instance.database;

    return await db.insert(
      'favorites',
      favorite,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ ALL
  Future<List<Map<String, dynamic>>> getAllFavorites() async {
    final db = await instance.database;
    return await db.query('favorites', orderBy: 'id DESC');
  }

  // CHECK FAVORITE
  Future<bool> isFavorite(int characterId) async {
    final db = await instance.database;
    final result = await db.query(
      'favorites',
      where: 'id = ?',
      whereArgs: [characterId],
    );
    return result.isNotEmpty;
  }

  // DELETE BY CHARACTER ID
  Future<int> deleteFavorite(int characterId) async {
    final db = await instance.database;
    return await db.delete(
      'favorites',
      where: 'id = ?',
      whereArgs: [characterId],
    );
  }

  // DELETE ALL
  Future<int> deleteAllFavorites() async {
    final db = await instance.database;
    return await db.delete('favorites');
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
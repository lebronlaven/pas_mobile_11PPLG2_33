import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('shows.db'); 
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 3, 
      onCreate: _createDB,
      onUpgrade: _onUpgrade,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY';
    const textType = 'TEXT NOT NULL';
    const textTypeNullable = 'TEXT';

    await db.execute('''
      CREATE TABLE favorites (
        id $idType,
        nameShows $textType,
        urlShows $textTypeNullable,
        thumbImg $textTypeNullable,
        colorMain $textTypeNullable
      )
    ''');
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 3) {
      await db.execute('DROP TABLE IF EXISTS favorites');
      await _createDB(db, newVersion);
    }
  }

  Future<int> insertFavorite(Map<String, dynamic> favorite) async {
    final db = await instance.database;

    return await db.insert(
      'favorites',
      favorite,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getAllFavorites() async {
    final db = await instance.database;
    return await db.query('favorites', orderBy: 'id DESC');
  }

  Future<bool> isFavorite(int showId) async {
    final db = await instance.database;
    final result = await db.query(
      'favorites',
      where: 'id = ?',
      whereArgs: [showId],
    );
    return result.isNotEmpty;
  }

  Future<int> deleteFavorite(int showId) async {
    final db = await instance.database;
    return await db.delete(
      'favorites',
      where: 'id = ?',
      whereArgs: [showId],
    );
  }

  Future<int> deleteAllFavorites() async {
    final db = await instance.database;
    return await db.delete('favorites');
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
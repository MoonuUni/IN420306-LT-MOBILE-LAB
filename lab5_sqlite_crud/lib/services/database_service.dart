import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../models/user_model.dart';

/// Singleton wrapper around the local SQLite database.
class DatabaseService {
  DatabaseService._internal();
  static final DatabaseService instance = DatabaseService._internal();
  factory DatabaseService() => instance;

  static const String _dbName = 'users.db';
  static const int _dbVersion = 1;
  static const String tableUsers = 'Users';

  Database? _database;

  /// Opens the database lazily, only once for the whole app.
  Future<Database> get database async {
    return _database ??= await initDatabase();
  }

  Future<Database> initDatabase() async {
    // App-private documents folder, not readable by other apps.
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, _dbName);

    return openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $tableUsers (
            id TEXT PRIMARY KEY,
            name TEXT,
            email TEXT,
            age INTEGER
          )
        ''');
      },
    );
  }

  Future<void> insertUser(UserModel user) async {
    final db = await database;
    await db.insert(
      tableUsers,
      user.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<UserModel>> getUsers() async {
    final db = await database;
    final rows = await db.query(tableUsers, orderBy: 'name COLLATE NOCASE');
    return rows.map(UserModel.fromJson).toList();
  }

  Future<int> editUser(UserModel user) async {
    final db = await database;
    return db.update(
      tableUsers,
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  Future<int> deleteUser(String id) async {
    final db = await database;
    return db.delete(tableUsers, where: 'id = ?', whereArgs: [id]);
  }
}

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  DatabaseService._();

  static final DatabaseService instance = DatabaseService._();

  Database? _database;

  Future<Database> get database async {
    return _database ??= await openDatabase(
      join(await getDatabasesPath(), 'campus.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE tasks ('
          'id TEXT PRIMARY KEY, '
          'title TEXT NOT NULL, '
          'done INTEGER NOT NULL CHECK(done IN (0,1))'
          ')',
        );
      },
    );
  }
}

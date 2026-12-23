import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/catatan.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('catat_utang.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE catatan (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        nominal REAL NOT NULL,
        jenis TEXT NOT NULL,
        tanggal TEXT NOT NULL,
        jatuh_tempo TEXT,
        catatan TEXT,
        lunas INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  // CREATE
  Future<int> insert(Catatan c) async {
    final db = await database;
    return await db.insert('catatan', c.toMap());
  }

  // READ
  Future<List<Catatan>> getAll() async {
    final db = await database;
    final result = await db.query('catatan', orderBy: 'tanggal DESC');
    return result.map((m) => Catatan.fromMap(m)).toList();
  }

  // UPDATE
  Future<int> update(Catatan c) async {
    final db = await database;
    return await db.update(
      'catatan',
      c.toMap(),
      where: 'id = ?',
      whereArgs: [c.id],
    );
  }

  // DELETE
  Future<int> delete(int id) async {
    final db = await database;
    return await db.delete('catatan', where: 'id = ?', whereArgs: [id]);
  }
}
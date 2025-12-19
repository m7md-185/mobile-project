import 'package:path/path.dart';
import 'package:personal_notes_app/Feature/Home/models/note.dart';
import 'package:sqflite/sqflite.dart';

class DataBaseHelper {
  static Database? _db;
  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    String dbPath = await getDatabasesPath();
    String path = join(dbPath, "notes.db");
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
    CREATE TABLE notes(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        content TEXT,
        isFavorite INTEGER DEFAULT 0)
  ''');
  }

//create || insert
  Future<int> insertNote(Note note) async {
    final dbClient = await db;
    return await dbClient.insert("notes", note.toMap());
  }

//read
  Future<List<Note>> getNotes() async {
    final dbClient = await db;
    final result = await dbClient.query("notes");
    return result.map((map) => Note.fromMap(map)).toList();
  }

//update
  Future<int> updataNote(Note note) async {
    final dbClient = await db;
    return await dbClient.update(
      "notes",
      note.toMap(),
      where: "id=?",
      whereArgs: [note.id],
    );
  }

//Delete
  Future<int> deleteNote(int id) async {
    final dbClient = await db;
    return await dbClient.delete(
      "notes",
      where: "id=?",
      whereArgs: [id],
    );
  }
}

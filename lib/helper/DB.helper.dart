import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();

  DatabaseHelper._internal();

  static DatabaseHelper get instance => _instance;

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      print('Banco já instanciado!');
      return _database!;
    }
    _database = await _todoDataBase();
    return _database!;
  }

  Future<Database> _todoDataBase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'todo_database.db');

    final bool dbExists = await databaseExists(path);

    if (dbExists) {
      print('Banco de dados já existe!');
    } else {
      print('Criando novo banco de dados...');
    }

    final database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
            'CREATE TABLE tasks (id INTEGER PRIMARY KEY, name TEXT, description TEXT, is_check INT, prioridade TEXT)');
      },
    );
    return database;
  }
}

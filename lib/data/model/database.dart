import 'package:data_wise/data/model/database_exeption.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class LocationDatabase {
  static final String datanameName = 'known_locations';
  LocationDatabase._internal();
  Database? _database;
  static Future<Database> database = LocationDatabase._internal()
      ._getDatabase();
  Future<Database> _init() async {
    final databaseRootPath = await getDatabasesPath();
    final dbPath = join(databaseRootPath, "LocationDatabase");
    return await openDatabase(dbPath, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute("""CREATE TABLE $datanameName (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  latitude REAL NOT NULL,
  longitude REAL NOT NULL,
  radius REAL NOT NULL,
  dataSaverEnabled INTEGER NOT NULL
);
""");
  }

  Future<Database> _getDatabase() async {
    try {
      return _database ??= await _init();
    } catch (e) {
      throw DatabaseExeption();
    }
  }
}

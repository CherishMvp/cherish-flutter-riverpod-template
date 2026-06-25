import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('miniapp_registry.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getApplicationDocumentsDirectory();
    final path = join(dbPath.path, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'TEXT PRIMARY KEY';
    const textType = 'TEXT';
    const intType = 'INTEGER';

    await db.execute('''
CREATE TABLE miniapp_registry (
  appId $idType,
  name $textType NOT NULL,
  description $textType,
  iconUrl $textType,
  active_version $textType NOT NULL,
  status $intType DEFAULT 1,
  install_time $intType NOT NULL,
  last_used_time $intType,
  extra_config $textType
)
''');
  }

  Future<int> insertMiniApp(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert('miniapp_registry', row, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Map<String, dynamic>>> getAllMiniApps() async {
    final db = await instance.database;
    return await db.query('miniapp_registry');
  }

  Future<Map<String, dynamic>?> getMiniApp(String appId) async {
    final db = await instance.database;
    final maps = await db.query(
      'miniapp_registry',
      where: 'appId = ?',
      whereArgs: [appId],
    );
    if (maps.isNotEmpty) {
      return maps.first;
    }
    return null;
  }

  Future<int> updateMiniApp(Map<String, dynamic> row) async {
    final db = await instance.database;
    final id = row['appId'];
    return await db.update(
      'miniapp_registry',
      row,
      where: 'appId = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteMiniApp(String appId) async {
    final db = await instance.database;
    return await db.delete(
      'miniapp_registry',
      where: 'appId = ?',
      whereArgs: [appId],
    );
  }
}

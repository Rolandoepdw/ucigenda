import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/core/services/db/migrations.dart';

class SQFLiteDatabaseRepository implements DatabaseRepository {
  static final SQFLiteDatabaseRepository instance =
      SQFLiteDatabaseRepository._init();

  static Database? _database;

  // The database version. Increment this number whenever you change the schema.
  static const int _version = 1;

  SQFLiteDatabaseRepository._init();

  @override
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('ucigenda.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: _version,
      onCreate: _createDB,
      onUpgrade: _onUpgrade,
      onConfigure: _onConfigure,
    );
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _createDB(Database db, int version) async {
    final batch = db.batch();
    for (final table in MigrationsV1.initialTables) {
      batch.execute(table);
    }
    await batch.commit(noResult: true);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {}

  @override
  Future<int> insert(String table, Map<String, Object?> values) async {
    final db = await database;
    return db.insert(
      table,
      values,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<List<Map<String, Object?>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    final db = await database;
    return db.query(
      table,
      distinct: distinct,
      columns: columns,
      where: where,
      whereArgs: whereArgs,
      groupBy: groupBy,
      having: having,
      orderBy: orderBy,
      limit: limit,
      offset: offset,
    );
  }

  @override
  Future<int> update(
    String table,
    Map<String, Object?> values, {
    String? where,
    List<Object?>? whereArgs,
  }) async {
    final db = await database;
    return db.update(
      table,
      values,
      where: where,
      whereArgs: whereArgs,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<int> delete(
    String table, {
    String? where,
    List<Object?>? whereArgs,
  }) async {
    final db = await database;
    return db.delete(table, where: where, whereArgs: whereArgs);
  }

  @override
  Future<List<Map<String, Object?>>> rawQuery(
    String sql, [
    List<Object?>? arguments,
  ]) async {
    final db = await database;
    return db.rawQuery(sql, arguments);
  }

  @override
  Future<Batch> batch() async {
    final db = await database;
    return db.batch();
  }

  @override
  Future<T> transaction<T>(Future<T> Function(Transaction txn) action) async {
    final db = await database;
    return db.transaction(action);
  }

  @override
  Future<void> close() async {
    final db = await database;
    _database = null;
    db.close();
  }

  @override
  Future<void> init() async {
    await database; // Accessing the getter will initialize the database
  }
}

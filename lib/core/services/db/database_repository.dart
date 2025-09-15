import 'package:sqflite/sqflite.dart';

/// Abstract interface for the database repository.
///
/// This contract defines a generic gateway for database operations, abstracting
/// the underlying technology (sqflite). Feature-specific repositories will use
/// this service to perform CRUD operations.
abstract class DatabaseRepository {
  /// Provides direct access to the low-level database instance.
  /// Use this for complex operations not covered by the generic methods.
  Future<Database> get database;

  /// Inserts a row into the given [table].
  Future<int> insert(String table, Map<String, Object?> values);

  /// Queries the given [table] and returns a list of rows.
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
  });

  /// Updates rows in the [table].
  Future<int> update(
    String table,
    Map<String, Object?> values, {
    String? where,
    List<Object?>? whereArgs,
  });

  /// Deletes rows from the [table].
  Future<int> delete(String table, {String? where, List<Object?>? whereArgs});

  /// Executes a raw SQL query.
  Future<List<Map<String, Object?>>> rawQuery(
    String sql, [
    List<Object?>? arguments,
  ]);

  /// Creates a batch, used for performing multiple operations in a single atomic operation.
  Future<Batch> batch();

  /// Executes a transaction on the database.
  Future<T> transaction<T>(Future<T> Function(Transaction txn) action);

  /// Closes the database connection.
  Future<void> close();

  Future<void> init();
}

import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/modules/recurrence_exceptions/data/datasources/recurrence_exception_datasource.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/entities/recurrence_exception.dart';

class RecurrenceExceptionLocalDataSource
    implements RecurrenceExceptionDataSource {
  final DatabaseRepository _databaseRepository;

  RecurrenceExceptionLocalDataSource(this._databaseRepository);

  @override
  Future<void> deleteRecurrenceException(String id) async {
    await _databaseRepository.delete(
      'RecurrenceExceptions',
      where: 'recurrenceExceptionId = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<RecurrenceException?> getRecurrenceExceptionById(String id) async {
    final maps = await _databaseRepository.query(
      'RecurrenceExceptions',
      where: 'recurrenceExceptionId = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return RecurrenceException.fromMap(maps.first);
    } else {
      return null;
    }
  }

  @override
  Future<List<RecurrenceException>> getRecurrenceExceptions() async {
    final maps = await _databaseRepository.query('RecurrenceExceptions');

    return maps.map((map) => RecurrenceException.fromMap(map)).toList();
  }

  @override
  Future<void> insertRecurrenceException(
    RecurrenceException recurrenceException,
  ) async {
    await _databaseRepository.insert(
      'RecurrenceExceptions',
      recurrenceException.toMap(),
    );
  }

  @override
  Future<void> updateRecurrenceException(
    RecurrenceException recurrenceException,
  ) async {
    await _databaseRepository.update(
      'RecurrenceExceptions',
      recurrenceException.toMap(),
      where: 'recurrenceExceptionId = ?',
      whereArgs: [recurrenceException.recurrenceExceptionId],
    );
  }

  @override
  Future<List<RecurrenceException>> getRecurrenceExceptionsByTaskTemplateId(
    String taskTemplateId,
  ) async {
    final maps = await _databaseRepository.query(
      'RecurrenceExceptions',
      where: 'taskTemplateId = ?',
      whereArgs: [taskTemplateId],
    );

    return maps.map((map) => RecurrenceException.fromMap(map)).toList();
  }
}

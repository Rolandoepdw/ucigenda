import 'package:ucigenda/modules/recurrence_exceptions/data/datasources/recurrence_exception_datasource.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/repositories/recurrence_exception_repository.dart';

class RecurrenceExceptionRepositoryImpl
    implements RecurrenceExceptionRepository {
  final RecurrenceExceptionDataSource _dataSource;

  RecurrenceExceptionRepositoryImpl(this._dataSource);

  @override
  Future<void> deleteRecurrenceException(String id) {
    return _dataSource.deleteRecurrenceException(id);
  }

  @override
  Future<RecurrenceException?> getRecurrenceExceptionById(String id) {
    return _dataSource.getRecurrenceExceptionById(id);
  }

  @override
  Future<List<RecurrenceException>> getRecurrenceExceptions() {
    return _dataSource.getRecurrenceExceptions();
  }

  @override
  Future<void> insertRecurrenceException(
    RecurrenceException recurrenceException,
  ) {
    return _dataSource.insertRecurrenceException(recurrenceException);
  }

  @override
  Future<void> updateRecurrenceException(
    RecurrenceException recurrenceException,
  ) {
    return _dataSource.updateRecurrenceException(recurrenceException);
  }

  @override
  Future<List<RecurrenceException>> getRecurrenceExceptionsByTaskTemplateId(
    String taskTemplateId,
  ) {
    return _dataSource.getRecurrenceExceptionsByTaskTemplateId(taskTemplateId);
  }
}

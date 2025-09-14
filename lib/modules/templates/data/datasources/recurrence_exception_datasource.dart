import 'package:ucigenda/modules/templates/domain/entities/recurrence_exception.dart';

abstract class RecurrenceExceptionDataSource {
  Future<List<RecurrenceException>> getRecurrenceExceptions();

  Future<RecurrenceException?> getRecurrenceExceptionById(String id);

  Future<List<RecurrenceException>> getRecurrenceExceptionsForTaskTemplate(
    String taskTemplateId,
  );

  Future<void> insertRecurrenceException(
    RecurrenceException recurrenceException,
  );

  Future<void> updateRecurrenceException(
    RecurrenceException recurrenceException,
  );

  Future<void> deleteRecurrenceException(String id);
}

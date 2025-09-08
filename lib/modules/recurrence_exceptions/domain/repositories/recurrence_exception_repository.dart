import 'package:ucigenda/modules/recurrence_exceptions/domain/entities/recurrence_exception.dart';

abstract class RecurrenceExceptionRepository {
  Future<List<RecurrenceException>> getRecurrenceExceptions();

  Future<RecurrenceException?> getRecurrenceExceptionById(String id);

  Future<void> insertRecurrenceException(
    RecurrenceException recurrenceException,
  );

  Future<void> updateRecurrenceException(
    RecurrenceException recurrenceException,
  );

  Future<void> deleteRecurrenceException(String id);

  Future<List<RecurrenceException>> getRecurrenceExceptionsByTaskTemplateId(
    String taskTemplateId,
  );
}

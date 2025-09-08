import 'package:ucigenda/modules/recurrence_exceptions/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/repositories/recurrence_exception_repository.dart';

class InsertRecurrenceException {
  final RecurrenceExceptionRepository repository;

  InsertRecurrenceException(this.repository);

  Future<void> call(RecurrenceException recurrenceException) {
    return repository.insertRecurrenceException(recurrenceException);
  }
}

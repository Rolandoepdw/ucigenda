import 'package:ucigenda/modules/templates/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/templates/domain/repositories/recurrence_exception_repository.dart';

class InsertRecurrenceException {
  final RecurrenceExceptionRepository repository;

  InsertRecurrenceException(this.repository);

  Future<void> call(RecurrenceException recurrenceException) {
    return repository.insertRecurrenceException(recurrenceException);
  }
}

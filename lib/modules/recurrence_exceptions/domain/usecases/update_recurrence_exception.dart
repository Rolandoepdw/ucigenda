import 'package:ucigenda/modules/recurrence_exceptions/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/repositories/recurrence_exception_repository.dart';

class UpdateRecurrenceException {
  final RecurrenceExceptionRepository repository;

  UpdateRecurrenceException(this.repository);

  Future<void> call(RecurrenceException recurrenceException) {
    return repository.updateRecurrenceException(recurrenceException);
  }
}

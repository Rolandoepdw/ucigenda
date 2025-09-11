import 'package:ucigenda/modules/templates/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/templates/domain/repositories/recurrence_exception_repository.dart';

class UpdateRecurrenceException {
  final RecurrenceExceptionRepository repository;

  UpdateRecurrenceException(this.repository);

  Future<void> call(RecurrenceException recurrenceException) {
    return repository.updateRecurrenceException(recurrenceException);
  }
}

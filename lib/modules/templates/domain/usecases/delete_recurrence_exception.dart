import 'package:ucigenda/modules/templates/domain/repositories/recurrence_exception_repository.dart';

class DeleteRecurrenceException {
  final RecurrenceExceptionRepository repository;

  DeleteRecurrenceException(this.repository);

  Future<void> call(String id) {
    return repository.deleteRecurrenceException(id);
  }
}

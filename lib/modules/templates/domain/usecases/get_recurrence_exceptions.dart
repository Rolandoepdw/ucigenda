import 'package:ucigenda/modules/templates/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/templates/domain/repositories/recurrence_exception_repository.dart';

class GetRecurrenceExceptions {
  final RecurrenceExceptionRepository repository;

  GetRecurrenceExceptions(this.repository);

  Future<List<RecurrenceException>> call() {
    return repository.getRecurrenceExceptions();
  }
}

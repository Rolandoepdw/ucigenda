import 'package:ucigenda/modules/templates/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/templates/domain/repositories/recurrence_exception_repository.dart';

class GetRecurrenceExceptionById {
  final RecurrenceExceptionRepository repository;

  GetRecurrenceExceptionById(this.repository);

  Future<RecurrenceException?> call(String id) {
    return repository.getRecurrenceExceptionById(id);
  }
}

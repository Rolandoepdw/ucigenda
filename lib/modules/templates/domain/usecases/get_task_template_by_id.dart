import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';

class GetTaskTemplateById {
  final TaskTemplateRepository repository;

  GetTaskTemplateById(this.repository);

  Future<TaskTemplate?> call(String id) {
    return repository.getTaskTemplateById(id);
  }
}

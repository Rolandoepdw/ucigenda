import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';

class GetTaskTemplates {
  final TaskTemplateRepository repository;

  GetTaskTemplates(this.repository);

  Future<List<TaskTemplate>> call() {
    return repository.getTaskTemplates();
  }
}

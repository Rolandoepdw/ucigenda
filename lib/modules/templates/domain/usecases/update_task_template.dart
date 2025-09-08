import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';

class UpdateTaskTemplate {
  final TaskTemplateRepository repository;

  UpdateTaskTemplate(this.repository);

  Future<void> call(TaskTemplate taskTemplate) {
    return repository.updateTaskTemplate(taskTemplate);
  }
}

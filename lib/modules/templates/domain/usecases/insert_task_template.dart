import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';

class InsertTaskTemplate {
  final TaskTemplateRepository repository;

  InsertTaskTemplate(this.repository);

  Future<void> call(TaskTemplate taskTemplate) {
    return repository.insertTaskTemplate(taskTemplate);
  }
}

import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';

class DeleteTaskTemplate {
  final TaskTemplateRepository repository;

  DeleteTaskTemplate(this.repository);

  Future<void> call(String id) {
    return repository.deleteTaskTemplate(id);
  }
}

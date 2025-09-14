import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';

class TemplateInUseException implements Exception {
  final String message;

  TemplateInUseException(this.message);
}

class DeleteTaskTemplate {
  final TaskTemplateRepository _taskTemplateRepository;
  final TaskRepository _taskRepository;

  DeleteTaskTemplate(this._taskTemplateRepository, this._taskRepository);

  Future<void> call(String templateId) async {
    // 1. Check if the template is used in any work plan
    final bool isInUse = await _taskRepository.hasTasksInWorkPlan(templateId);

    // 2. If it is in use, throw an exception
    if (isInUse) {
      throw TemplateInUseException(
        'Cannot delete. Template is part of one or more Work Plans.',
      );
    }

    // 3. If not in use, proceed with deletion
    await _taskTemplateRepository.deleteTaskTemplate(templateId);
  }
}

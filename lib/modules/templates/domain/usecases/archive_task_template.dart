import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';

enum ArchiveStrategy { archiveOnly, cleanFuture }

class ArchiveTaskTemplate {
  final TaskTemplateRepository _taskTemplateRepository;
  final TaskRepository _taskRepository;

  ArchiveTaskTemplate(this._taskTemplateRepository, this._taskRepository);

  Future<void> call({
    required TaskTemplate template,
    required bool isArchiving,
    ArchiveStrategy strategy = ArchiveStrategy.archiveOnly,
  }) async {
    // 1. Update the template's active status
    final updatedTemplate = template.copyWith(isActive: !isArchiving);
    await _taskTemplateRepository.updateTaskTemplate(updatedTemplate);

    // 2. If archiving, handle future tasks based on strategy
    if (isArchiving && strategy == ArchiveStrategy.cleanFuture) {
      await _taskRepository.deleteUnmodifiedFutureTasksForTemplate(
        template.taskTemplateId,
      );
    }
  }
}

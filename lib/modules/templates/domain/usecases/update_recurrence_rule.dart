import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';

enum RecurrenceUpdateStrategy { resetFuture, preserveChanges }

class UpdateRecurrenceRule {
  final TaskTemplateRepository _taskTemplateRepository;
  final TaskRepository _taskRepository;

  UpdateRecurrenceRule(this._taskTemplateRepository, this._taskRepository);

  Future<void> call(
    TaskTemplate template, // The template with the NEW rrule
    RecurrenceUpdateStrategy strategy,
  ) async {
    // 1. Always update the template itself
    await _taskTemplateRepository.updateTaskTemplate(template);

    // 2. Handle future tasks based on strategy
    if (strategy == RecurrenceUpdateStrategy.resetFuture) {
      await _taskRepository.deleteAllFutureTasksForTemplate(
        template.taskTemplateId,
      );
    } else {
      // preserveChanges
      await _taskRepository.deleteUnmodifiedFutureTasksForTemplate(
        template.taskTemplateId,
      );
    }

    // Note: The generation of new tasks with the new rrule is not part of this use case.
    // This use case only cleans up the old tasks. The UI or another service will be
    // responsible for triggering the regeneration.
  }
}

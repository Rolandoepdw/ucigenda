import 'package:ucigenda/modules/planning/domain/entities/task.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';

enum UpdateStrategy { templateOnly, protectChanges, overwriteAll }

class UpdateTemplateAndFutureTasks {
  final TaskTemplateRepository _taskTemplateRepository;
  final TaskRepository _taskRepository;

  UpdateTemplateAndFutureTasks(
    this._taskTemplateRepository,
    this._taskRepository,
  );

  Future<void> call(TaskTemplate template, UpdateStrategy strategy) async {
    // 1. Always update the template itself
    await _taskTemplateRepository.updateTaskTemplate(template);

    // 2. Handle future tasks based on strategy
    if (strategy == UpdateStrategy.templateOnly) {
      return; // Done
    }

    final futureTasks = await _taskRepository.getFutureTasksForTemplate(
      template.taskTemplateId,
    );

    if (futureTasks.isEmpty) {
      return; // No tasks to update
    }

    List<Task> tasksToUpdate;

    if (strategy == UpdateStrategy.protectChanges) {
      tasksToUpdate = futureTasks.where((task) => !task.wasModified).toList();
    } else {
      // OverwriteAll
      tasksToUpdate = futureTasks;
    }

    if (tasksToUpdate.isEmpty) {
      return; // No tasks to update after filtering
    }

    // Create a list of updated tasks
    final updatedTasks = tasksToUpdate.map((task) {
      return task.copyWith(
        title: template.title,
        description: template.description,
        color: template.color,
        startTime: template.startTime,
        endTime: template.endTime,
        location: template.location,
        // Keep original date, id, and other critical fields
      );
    }).toList();

    await _taskRepository.bulkUpdateTasks(updatedTasks);
  }
}

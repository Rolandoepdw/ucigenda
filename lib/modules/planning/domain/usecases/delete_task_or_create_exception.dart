import 'package:ucigenda/core/utils/uuid_generator.dart';
import 'package:ucigenda/modules/planning/domain/entities/task.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';
import 'package:ucigenda/modules/templates/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/templates/domain/repositories/recurrence_exception_repository.dart';

class DeleteTaskOrCrateException {
  final TaskRepository _taskRepository;
  final RecurrenceExceptionRepository _recurrenceExceptionRepository;
  final UuidGenerator _uuidGenerator;

  DeleteTaskOrCrateException(
    this._taskRepository,
    this._recurrenceExceptionRepository,
    this._uuidGenerator,
  );

  Future<void> call({required Task task, required bool isVirtual}) async {
    if (isVirtual) {
      // For a virtual task, create a recurrence exception to prevent it from being
      // generated in the future.
      if (task.taskTemplateId == null) {
        // This should not happen for a virtual task, but as a safeguard:
        throw Exception(
          'Cannot create recurrence exception for a task with no template.',
        );
      }

      final newException = RecurrenceException(
        recurrenceExceptionId: _uuidGenerator.generateV4(),
        taskTemplateId: task.taskTemplateId!,
        originalDate: task.date,
        isUserGenerated: true,
      );
      await _recurrenceExceptionRepository.insertRecurrenceException(
        newException,
      );
    } else {
      // For a concrete task, perform a soft delete.
      final softDeletedTask = task.copyWith(wasDeleted: true);
      await _taskRepository.updateTask(softDeletedTask);
    }
  }
}

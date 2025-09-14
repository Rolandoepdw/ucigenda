import 'package:ucigenda/modules/planning/domain/entities/task.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';

class ModifyVirtualTask {
  final TaskRepository _repository;

  ModifyVirtualTask(this._repository);

  /// Takes a task object that has been modified in memory (a virtual task)
  /// and persists it as a concrete, modified task.
  Future<void> call(Task modifiedTask) async {
    // Ensure the task is marked as modified and insert it.
    final concreteTask = modifiedTask.copyWith(wasModified: true);
    await _repository.insertTask(concreteTask);
  }
}

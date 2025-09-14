import 'package:ucigenda/modules/planning/domain/entities/task.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';

class CompleteVirtualTask {
  final TaskRepository _repository;

  CompleteVirtualTask(this._repository);

  /// Takes a task object that is virtual and persists it as a concrete,
  /// completed task.
  Future<void> call(Task virtualTask) async {
    // A virtual task being completed becomes concrete.
    // It's also considered modified from its template's default state.
    final concreteTask = virtualTask.copyWith(
      isCompleted: true,
      wasModified: true, // Completing is a form of modification
    );
    await _repository.insertTask(concreteTask);
  }
}

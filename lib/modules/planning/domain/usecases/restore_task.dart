import 'package:ucigenda/modules/planning/domain/entities/task.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';

class RestoreTask {
  final TaskRepository _repository;

  RestoreTask(this._repository);

  /// Takes a soft-deleted task and restores it by setting its `wasDeleted`
  /// flag back to false.
  Future<void> call(Task taskToRestore) async {
    if (!taskToRestore.wasDeleted) {
      // To prevent accidental updates, only act on tasks that are actually deleted.
      return;
    }
    final restoredTask = taskToRestore.copyWith(wasDeleted: false);
    await _repository.updateTask(restoredTask);
  }
}

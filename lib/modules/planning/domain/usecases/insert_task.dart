import 'package:ucigenda/modules/planning/domain/entities/task.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';

class InsertTask {
  final TaskRepository repository;

  InsertTask(this.repository);

  Future<void> call(Task task) async {
    await repository.insertTask(task);
  }
}

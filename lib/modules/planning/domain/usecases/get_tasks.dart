import 'package:ucigenda/modules/planning/domain/entities/task.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';

class GetTasks {
  final TaskRepository repository;

  GetTasks(this.repository);

  Future<List<Task>> call() async {
    return await repository.getTasks();
  }
}

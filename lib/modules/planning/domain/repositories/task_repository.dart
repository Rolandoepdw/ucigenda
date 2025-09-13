import 'package:ucigenda/modules/planning/domain/entities/task.dart';

abstract class TaskRepository {
  Future<Task?> getTaskById(String id);

  Future<List<Task>> getTasks();

  Future<void> insertTask(Task task);

  Future<void> updateTask(Task task);

  Future<void> deleteTask(String id);
}

import 'package:ucigenda/modules/planning/domain/entities/task.dart';

abstract class TaskRepository {
  Future<List<Task>> getTasks();

  Future<Task?> getTaskById(String id);

  Future<void> insertTask(Task task);

  Future<void> updateTask(Task task);

  Future<void> deleteTask(String id);
}

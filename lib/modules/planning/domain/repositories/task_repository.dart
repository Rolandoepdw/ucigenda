import 'package:ucigenda/modules/planning/domain/entities/task.dart';

abstract class TaskRepository {
  Future<List<Task>> getTasks();

  Future<Task?> getTaskById(String id);

  Future<List<Task>> getFutureTasksForTemplate(String templateId);

  Future<List<Task>> getTasksForWorkPlan(String workPlanId);

  Future<void> insertTask(Task task);

  Future<void> bulkInsertTasks(List<Task> tasks);

  Future<void> updateTask(Task task);

  Future<void> bulkUpdateTasks(List<Task> tasks);

  Future<void> deleteTask(String id);

  Future<void> deleteAllFutureTasksForTemplate(String templateId);

  Future<void> deleteUnmodifiedFutureTasksForTemplate(String templateId);

  Future<bool> hasTasksInWorkPlan(String templateId);
}

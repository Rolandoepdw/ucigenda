import 'package:ucigenda/modules/planning/data/datasources/task_datasource.dart';
import 'package:ucigenda/modules/planning/domain/entities/task.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskDataSource localDataSource;

  TaskRepositoryImpl(this.localDataSource);

  @override
  Future<List<Task>> getTasks() async {
    final taskMaps = await localDataSource.getTasks();
    return taskMaps.map((map) => Task.fromMap(map)).toList();
  }

  @override
  Future<Task?> getTaskById(String id) async {
    final taskMap = await localDataSource.getTaskById(id);
    return taskMap != null ? Task.fromMap(taskMap) : null;
  }

  @override
  Future<List<Task>> getFutureTasksForTemplate(String templateId) async {
    final taskMaps = await localDataSource.getFutureTasksForTemplate(
      templateId,
    );
    return taskMaps.map((map) => Task.fromMap(map)).toList();
  }

  @override
  Future<List<Task>> getTasksForWorkPlan(String workPlanId) async {
    final taskMaps = await localDataSource.getTasksForWorkPlan(workPlanId);
    return taskMaps.map((map) => Task.fromMap(map)).toList();
  }

  @override
  Future<void> insertTask(Task task) async {
    await localDataSource.insertTask(task.toMap());
  }

  @override
  Future<void> bulkInsertTasks(List<Task> tasks) async {
    final taskMaps = tasks.map((t) => t.toMap()).toList();
    await localDataSource.bulkInsertTasks(taskMaps);
  }

  @override
  Future<void> updateTask(Task task) async {
    await localDataSource.updateTask(task.toMap());
  }

  @override
  Future<void> bulkUpdateTasks(List<Task> tasks) async {
    final taskMaps = tasks.map((t) => t.toMap()).toList();
    await localDataSource.bulkUpdateTasks(taskMaps);
  }

  @override
  Future<void> deleteTask(String id) async {
    await localDataSource.deleteTask(id);
  }

  @override
  Future<void> deleteAllFutureTasksForTemplate(String templateId) async {
    await localDataSource.deleteAllFutureTasksForTemplate(templateId);
  }

  @override
  Future<void> deleteUnmodifiedFutureTasksForTemplate(String templateId) async {
    await localDataSource.deleteUnmodifiedFutureTasksForTemplate(templateId);
  }

  @override
  Future<bool> hasTasksInWorkPlan(String templateId) async {
    return await localDataSource.hasTasksInWorkPlan(templateId);
  }
}

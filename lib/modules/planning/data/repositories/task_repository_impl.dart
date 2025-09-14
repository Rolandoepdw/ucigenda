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
  Future<void> insertTask(Task task) async {
    await localDataSource.insertTask(task.toMap());
  }

  @override
  Future<void> updateTask(Task task) async {
    await localDataSource.updateTask(task.toMap());
  }

  @override
  Future<void> deleteTask(String id) async {
    await localDataSource.deleteTask(id);
  }
}

import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/modules/planning/data/datasources/task_datasource.dart';

class TaskLocalDataSource implements TaskDataSource {
  final DatabaseRepository databaseRepository;

  TaskLocalDataSource(this.databaseRepository);

  @override
  Future<void> deleteTask(String id) async {
    await databaseRepository.delete(
      'Tasks',
      where: 'taskId = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<Map<String, dynamic>?> getTaskById(String id) async {
    final result = await databaseRepository.query(
      'Tasks',
      where: 'taskId = ?',
      whereArgs: [id],
    );
    return result.isNotEmpty ? result.first : null;
  }

  @override
  Future<List<Map<String, dynamic>>> getTasks() async {
    return await databaseRepository.query('Tasks');
  }

  @override
  Future<void> insertTask(Map<String, dynamic> taskMap) async {
    await databaseRepository.insert('Tasks', taskMap);
  }

  @override
  Future<void> updateTask(Map<String, dynamic> taskMap) async {
    await databaseRepository.update(
      'Tasks',
      taskMap,
      where: 'taskId = ?',
      whereArgs: [taskMap['taskId']],
    );
  }
}

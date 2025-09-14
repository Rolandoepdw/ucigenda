import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/modules/planning/data/datasources/task_datasource.dart';

class TaskLocalDataSource implements TaskDataSource {
  final DatabaseRepository databaseRepository;

  TaskLocalDataSource(this.databaseRepository);

  @override
  Future<List<Map<String, dynamic>>> getTasks() async {
    return await databaseRepository.query('Tasks');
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
  Future<List<Map<String, dynamic>>> getFutureTasksForTemplate(
    String templateId,
  ) async {
    final today = DateTime.now().toIso8601String().split('T').first;
    return await databaseRepository.query(
      'Tasks',
      where: 'taskTemplateId = ? AND date > ? AND isCompleted = 0',
      whereArgs: [templateId, today],
    );
  }

  @override
  Future<List<Map<String, dynamic>>> getTasksForWorkPlan(
    String workPlanId,
  ) async {
    return await databaseRepository.query(
      'Tasks',
      where: 'workPlanId = ?',
      whereArgs: [workPlanId],
    );
  }

  @override
  Future<void> insertTask(Map<String, dynamic> taskMap) async {
    await databaseRepository.insert('Tasks', taskMap);
  }

  @override
  Future<void> bulkInsertTasks(List<Map<String, dynamic>> taskMaps) async {
    final batch = await databaseRepository.batch();
    for (final taskMap in taskMaps) {
      batch.insert('Tasks', taskMap);
    }
    await batch.commit(noResult: true);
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

  @override
  Future<void> bulkUpdateTasks(List<Map<String, dynamic>> taskMaps) async {
    final batch = await databaseRepository.batch();
    for (final taskMap in taskMaps) {
      batch.update(
        'Tasks',
        taskMap,
        where: 'taskId = ?',
        whereArgs: [taskMap['taskId']],
      );
    }
    await batch.commit(noResult: true);
  }

  @override
  Future<void> deleteTask(String id) async {
    await databaseRepository.delete(
      'Tasks',
      where: 'taskId = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> deleteAllFutureTasksForTemplate(String templateId) async {
    final today = DateTime.now().toIso8601String().split('T').first;
    await databaseRepository.delete(
      'Tasks',
      where: 'taskTemplateId = ? AND date > ?',
      whereArgs: [templateId, today],
    );
  }

  @override
  Future<void> deleteUnmodifiedFutureTasksForTemplate(String templateId) async {
    final today = DateTime.now().toIso8601String().split('T').first;
    await databaseRepository.delete(
      'Tasks',
      where: 'taskTemplateId = ? AND date > ? AND wasModified = 0',
      whereArgs: [templateId, today],
    );
  }

  @override
  Future<bool> hasTasksInWorkPlan(String templateId) async {
    final result = await databaseRepository.query(
      'Tasks',
      where: 'taskTemplateId = ? AND workPlanId IS NOT NULL',
      whereArgs: [templateId],
      limit: 1,
    );
    return result.isNotEmpty;
  }
}

import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/modules/templates/data/datasources/task_template_datasource.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';

class TaskTemplateLocalDataSource implements TaskTemplateDataSource {
  final DatabaseRepository _databaseRepository;

  TaskTemplateLocalDataSource(this._databaseRepository);

  @override
  Future<void> deleteTaskTemplate(String id) async {
    await _databaseRepository.delete(
      'TaskTemplates',
      where: 'taskTemplateId = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<TaskTemplate?> getTaskTemplateById(String id) async {
    final maps = await _databaseRepository.query(
      'TaskTemplates',
      where: 'taskTemplateId = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return TaskTemplate.fromMap(maps.first);
    } else {
      return null;
    }
  }

  @override
  Future<List<TaskTemplate>> getTaskTemplates() async {
    final maps = await _databaseRepository.query('TaskTemplates');

    return maps.map((map) => TaskTemplate.fromMap(map)).toList();
  }

  @override
  Future<void> insertTaskTemplate(TaskTemplate taskTemplate) async {
    await _databaseRepository.insert('TaskTemplates', taskTemplate.toMap());
  }

  @override
  Future<void> updateTaskTemplate(TaskTemplate taskTemplate) async {
    await _databaseRepository.update(
      'TaskTemplates',
      taskTemplate.toMap(),
      where: 'taskTemplateId = ?',
      whereArgs: [taskTemplate.taskTemplateId],
    );
  }

  @override
  Future<List<TaskTemplate>> getTaskTemplatesByTemplateIdAndDateRange(
    String taskTemplateId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    final maps = await _databaseRepository.query(
      'TaskTemplates',
      where: 'taskTemplateId = ? AND date BETWEEN ? AND ?',
      whereArgs: [
        taskTemplateId,
        startDate.toIso8601String(),
        endDate.toIso8601String(),
      ],
    );

    return maps.map((map) => TaskTemplate.fromMap(map)).toList();
  }
}

import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/modules/templates/data/datasources/task_template_datasource.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';

class TaskTemplateLocalDataSource implements TaskTemplateDataSource {
  final DatabaseRepository _databaseRepository;

  TaskTemplateLocalDataSource(this._databaseRepository);

  @override
  Future<List<TaskTemplate>> getTaskTemplates() async {
    final maps = await _databaseRepository.query('TaskTemplates');

    return maps.map((map) => TaskTemplate.fromMap(map)).toList();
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
  Future<void> deleteTaskTemplate(String id) async {
    await _databaseRepository.delete(
      'TaskTemplates',
      where: 'taskTemplateId = ?',
      whereArgs: [id],
    );
  }
}

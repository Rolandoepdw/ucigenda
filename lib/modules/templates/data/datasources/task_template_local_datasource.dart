import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/core/utils/date_time_utils.dart';
import 'package:ucigenda/modules/templates/data/datasources/task_template_datasource.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_filter_criteria.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_sort_criteria.dart';

class TaskTemplateLocalDataSource implements TaskTemplateDataSource {
  final DatabaseRepository _databaseRepository;

  TaskTemplateLocalDataSource(this._databaseRepository);

  @override
  Future<List<TaskTemplate>> getTaskTemplates({
    TaskTemplateFilterCriteria? criteria,
    TaskTemplateSortCriteria? sortCriteria,
  }) async {
    final List<String> whereClauses = [];
    final List<dynamic> whereArgs = [];

    if (criteria?.query != null && criteria!.query!.isNotEmpty) {
      whereClauses.add('(title LIKE ? OR description LIKE ?)');
      whereArgs
        ..add('%${criteria.query}%')
        ..add('%${criteria.query}%');
    }

    if (criteria?.isActive != null) {
      whereClauses.add('isActive = ?');
      whereArgs.add(criteria!.isActive! ? 1 : 0);
    }

    if (criteria?.projectId != null && criteria!.projectId!.isNotEmpty) {
      whereClauses.add('projectId = ?');
      whereArgs.add(criteria.projectId);
    }

    if (criteria?.priorities != null && criteria!.priorities!.isNotEmpty) {
      final placeholders = ('?' * criteria.priorities!.length)
          .split('')
          .join(',');
      whereClauses.add('priority IN ($placeholders)');
      whereArgs.addAll(criteria.priorities!.map((p) => p.value));
    }

    if (criteria?.startDate != null) {
      whereClauses.add('date >= ?');
      whereArgs.add(criteria!.startDate!.toIso8601String());
    }

    if (criteria?.endDate != null) {
      whereClauses.add('date <= ?');
      whereArgs.add(criteria!.endDate!.toIso8601String());
    }

    if (criteria?.minStartTime != null) {
      whereClauses.add('startTime >= ?');
      whereArgs.add(
        DateTimeUtils.toMinutesSinceMidnight(criteria!.minStartTime),
      );
    }

    if (criteria?.maxStartTime != null) {
      whereClauses.add('startTime <= ?');
      whereArgs.add(
        DateTimeUtils.toMinutesSinceMidnight(criteria!.maxStartTime),
      );
    }

    if (criteria?.minEndTime != null) {
      whereClauses.add('endTime >= ?');
      whereArgs.add(DateTimeUtils.toMinutesSinceMidnight(criteria!.minEndTime));
    }

    if (criteria?.maxEndTime != null) {
      whereClauses.add('endTime <= ?');
      whereArgs.add(DateTimeUtils.toMinutesSinceMidnight(criteria!.maxEndTime));
    }

    if (criteria?.location != null && criteria!.location!.isNotEmpty) {
      whereClauses.add('location LIKE ?');
      whereArgs.add('%${criteria.location}%');
    }

    if (criteria?.isScheduled != null) {
      whereClauses.add('isScheduled = ?');
      whereArgs.add(criteria!.isScheduled! ? 1 : 0);
    }

    String? orderBy;
    if (sortCriteria != null) {
      String column;
      switch (sortCriteria.sortBy) {
        case TaskTemplateSortBy.title:
          column = 'title';
          break;
        case TaskTemplateSortBy.date:
          column = 'date';
          break;
        case TaskTemplateSortBy.priority:
          column = 'priority';
          break;
        // Add other sortable fields here
      }
      orderBy =
          '$column ${sortCriteria.sortDirection == SortDirection.asc ? 'ASC' : 'DESC'}';
    }

    final maps = await _databaseRepository.query(
      'TaskTemplates',
      where: whereClauses.isNotEmpty ? whereClauses.join(' AND ') : null,
      whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
      orderBy: orderBy,
    );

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

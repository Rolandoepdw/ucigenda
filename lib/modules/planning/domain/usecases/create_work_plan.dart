import 'package:rrule/rrule.dart';
import 'package:ucigenda/core/utils/date_time_utils.dart';
import 'package:ucigenda/core/utils/uuid_generator.dart';
import 'package:ucigenda/modules/planning/domain/entities/task.dart';
import 'package:ucigenda/modules/planning/domain/entities/work_plan.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';
import 'package:ucigenda/modules/planning/domain/repositories/work_plan_repository.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';

class CreateWorkPlan {
  final WorkPlanRepository _workPlanRepository;
  final TaskRepository _taskRepository;
  final UuidGenerator _uuidGenerator;

  CreateWorkPlan(
    this._workPlanRepository,
    this._taskRepository,
    this._uuidGenerator,
  );

  Future<void> call({
    required String monthYear, // Format: YYYY-MM
    required List<TaskTemplate> selectedTemplates,
  }) async {
    // 1. Create and insert the WorkPlan
    final workPlanId = _uuidGenerator.generateV4();
    final newWorkPlan = WorkPlan(
      workPlanId: workPlanId,
      monthYear: monthYear,
      status: WorkPlanStatus.active,
    );
    await _workPlanRepository.insertWorkPlan(newWorkPlan);

    // 2. Generate all tasks from templates
    final List<Task> tasksToCreate = [];
    final (startDate, endDate) = DateTimeUtils.getMonthDateRange(monthYear);

    for (final template in selectedTemplates) {
      if (template.rrule == null) continue;

      final rrule = RecurrenceRule.fromString(template.rrule!);
      final occurrences = rrule.getInstances(
        start: startDate,
        after: startDate.subtract(const Duration(days: 1)),
        // Ensure start is inclusive
        before: endDate,
      );

      for (final date in occurrences) {
        final task = Task.fromTemplate(
          template: template,
          date: date,
          workPlanId: workPlanId,
          uuidGenerator: _uuidGenerator,
        );
        tasksToCreate.add(task);
      }
    }

    // 3. Bulk insert all generated tasks
    if (tasksToCreate.isNotEmpty) {
      await _taskRepository.bulkInsertTasks(tasksToCreate);
    }
  }
}

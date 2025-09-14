import 'package:ucigenda/modules/planning/domain/dto/work_plan_stats.dart';
import 'package:ucigenda/modules/planning/domain/entities/work_plan.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';
import 'package:ucigenda/modules/planning/domain/repositories/work_plan_repository.dart';

class GetWorkPlanStats {
  final WorkPlanRepository _workPlanRepository;
  final TaskRepository _taskRepository;

  GetWorkPlanStats(this._workPlanRepository, this._taskRepository);

  Future<WorkPlanStats> call(String workPlanId) async {
    final workPlan = await _workPlanRepository.getWorkPlanById(workPlanId);
    if (workPlan == null) {
      throw Exception('WorkPlan not found.');
    }

    final tasks = await _taskRepository.getTasksForWorkPlan(workPlanId);

    final int totalTasks = tasks.length;
    int completedTasks = 0;
    int addedTasks = 0;
    int modifiedTasks = 0;
    int deletedTasks = 0;
    int pendingTasks = 0;
    int overdueTasks = 0;
    int unfulfilledTasks = 0;

    final today = DateTime.now().toUtc();

    for (final task in tasks) {
      if (task.isCompleted) {
        completedTasks++;
      }
      if (task.wasAdded) {
        addedTasks++;
      }
      if (task.wasModified) {
        modifiedTasks++;
      }
      if (task.wasDeleted) {
        deletedTasks++;
      }

      if (!task.isCompleted && !task.wasDeleted) {
        // Only consider non-completed and non-deleted tasks for these statuses
        if (workPlan.status == WorkPlanStatus.active) {
          if (task.date.isAtSameMomentAs(today) || task.date.isAfter(today)) {
            pendingTasks++;
          } else if (task.date.isBefore(today)) {
            overdueTasks++;
          }
        } else if (workPlan.status == WorkPlanStatus.closed) {
          unfulfilledTasks++;
        }
      }
    }

    return WorkPlanStats(
      totalTasks: totalTasks,
      completedTasks: completedTasks,
      addedTasks: addedTasks,
      modifiedTasks: modifiedTasks,
      deletedTasks: deletedTasks,
      pendingTasks: pendingTasks,
      overdueTasks: overdueTasks,
      unfulfilledTasks: unfulfilledTasks,
    );
  }
}

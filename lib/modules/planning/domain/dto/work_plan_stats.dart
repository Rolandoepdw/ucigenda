import 'package:equatable/equatable.dart';

class WorkPlanStats extends Equatable {
  final int totalTasks;
  final int completedTasks;
  final int addedTasks;
  final int modifiedTasks;
  final int deletedTasks;
  final int pendingTasks;
  final int overdueTasks;
  final int unfulfilledTasks;

  double get completionRate =>
      totalTasks == 0 ? 0.0 : completedTasks / totalTasks;

  const WorkPlanStats({
    required this.totalTasks,
    required this.completedTasks,
    required this.addedTasks,
    required this.modifiedTasks,
    required this.deletedTasks,
    required this.pendingTasks,
    required this.overdueTasks,
    required this.unfulfilledTasks,
  });

  @override
  List<Object?> get props => [
    totalTasks,
    completedTasks,
    addedTasks,
    modifiedTasks,
    deletedTasks,
    pendingTasks,
    overdueTasks,
    unfulfilledTasks,
  ];
}

import 'package:ucigenda/modules/planning/domain/entities/work_plan.dart';
import 'package:ucigenda/modules/planning/domain/repositories/work_plan_repository.dart';

class UpdateWorkPlan {
  final WorkPlanRepository repository;

  UpdateWorkPlan(this.repository);

  Future<void> call(WorkPlan workPlan) {
    return repository.updateWorkPlan(workPlan);
  }
}

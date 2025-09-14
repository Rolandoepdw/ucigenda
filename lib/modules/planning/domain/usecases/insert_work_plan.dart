import 'package:ucigenda/modules/planning/domain/entities/work_plan.dart';
import 'package:ucigenda/modules/planning/domain/repositories/work_plan_repository.dart';

class InsertWorkPlan {
  final WorkPlanRepository repository;

  InsertWorkPlan(this.repository);

  Future<void> call(WorkPlan workPlan) {
    return repository.insertWorkPlan(workPlan);
  }
}

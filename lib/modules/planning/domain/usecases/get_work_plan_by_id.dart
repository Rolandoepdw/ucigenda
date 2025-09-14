import 'package:ucigenda/modules/planning/domain/entities/work_plan.dart';
import 'package:ucigenda/modules/planning/domain/repositories/work_plan_repository.dart';

class GetWorkPlanById {
  final WorkPlanRepository repository;

  GetWorkPlanById(this.repository);

  Future<WorkPlan?> call(String id) {
    return repository.getWorkPlanById(id);
  }
}

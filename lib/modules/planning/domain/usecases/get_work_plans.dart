import 'package:ucigenda/modules/planning/domain/entities/work_plan.dart';
import 'package:ucigenda/modules/planning/domain/repositories/work_plan_repository.dart';

class GetWorkPlans {
  final WorkPlanRepository repository;

  GetWorkPlans(this.repository);

  Future<List<WorkPlan>> call() {
    return repository.getWorkPlans();
  }
}

import 'package:ucigenda/modules/planning/domain/repositories/work_plan_repository.dart';

class DeleteWorkPlan {
  final WorkPlanRepository repository;

  DeleteWorkPlan(this.repository);

  Future<void> call(String id) {
    return repository.deleteWorkPlan(id);
  }
}

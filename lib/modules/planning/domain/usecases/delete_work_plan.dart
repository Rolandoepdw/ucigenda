import 'package:ucigenda/modules/planning/domain/repositories/work_plan_repository.dart';

class DeleteWorkPlan {
  final WorkPlanRepository _repository;

  DeleteWorkPlan(this._repository);

  Future<void> call(String workPlanId) async {
    await _repository.deleteWorkPlan(workPlanId);
  }
}

import 'package:ucigenda/modules/planning/domain/entities/work_plan.dart';
import 'package:ucigenda/modules/planning/domain/repositories/work_plan_repository.dart';

class ManageWorkPlanStatus {
  final WorkPlanRepository _repository;

  ManageWorkPlanStatus(this._repository);

  Future<void> call({
    required String workPlanId,
    required WorkPlanStatus newStatus,
  }) async {
    final workPlan = await _repository.getWorkPlanById(workPlanId);

    if (workPlan == null) {
      throw Exception('WorkPlan not found.');
    }

    final updatedWorkPlan = workPlan.copyWith(status: newStatus);
    await _repository.updateWorkPlan(updatedWorkPlan);
  }
}

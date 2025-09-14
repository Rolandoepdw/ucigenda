import 'package:ucigenda/modules/planning/data/datasources/work_plan_datasource.dart';
import 'package:ucigenda/modules/planning/domain/entities/work_plan.dart';
import 'package:ucigenda/modules/planning/domain/repositories/work_plan_repository.dart';

class WorkPlanRepositoryImpl implements WorkPlanRepository {
  final WorkPlanDataSource dataSource;

  WorkPlanRepositoryImpl(this.dataSource);

  @override
  Future<List<WorkPlan>> getWorkPlans() {
    return dataSource.getWorkPlans();
  }

  @override
  Future<WorkPlan?> getWorkPlanById(String id) {
    return dataSource.getWorkPlanById(id);
  }

  @override
  Future<void> insertWorkPlan(WorkPlan workPlan) {
    return dataSource.insertWorkPlan(workPlan);
  }

  @override
  Future<void> updateWorkPlan(WorkPlan workPlan) {
    return dataSource.updateWorkPlan(workPlan);
  }

  @override
  Future<void> deleteWorkPlan(String id) {
    return dataSource.deleteWorkPlan(id);
  }
}

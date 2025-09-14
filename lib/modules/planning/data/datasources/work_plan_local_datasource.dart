import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/modules/planning/data/datasources/work_plan_datasource.dart';
import 'package:ucigenda/modules/planning/domain/entities/work_plan.dart';

class WorkPlanLocalDataSource implements WorkPlanDataSource {
  final DatabaseRepository _databaseRepository;

  WorkPlanLocalDataSource(this._databaseRepository);

  @override
  Future<void> deleteWorkPlan(String id) async {
    await _databaseRepository.delete(
      'WorkPlans',
      where: 'workPlanId = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<WorkPlan?> getWorkPlanById(String id) async {
    final maps = await _databaseRepository.query(
      'WorkPlans',
      where: 'workPlanId = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return WorkPlan.fromMap(maps.first);
    } else {
      return null;
    }
  }

  @override
  Future<List<WorkPlan>> getWorkPlans() async {
    final maps = await _databaseRepository.query('WorkPlans');
    return maps.map((map) => WorkPlan.fromMap(map)).toList();
  }

  @override
  Future<void> insertWorkPlan(WorkPlan workPlan) async {
    await _databaseRepository.insert('WorkPlans', workPlan.toMap());
  }

  @override
  Future<void> updateWorkPlan(WorkPlan workPlan) async {
    await _databaseRepository.update(
      'WorkPlans',
      workPlan.toMap(),
      where: 'workPlanId = ?',
      whereArgs: [workPlan.workPlanId],
    );
  }
}

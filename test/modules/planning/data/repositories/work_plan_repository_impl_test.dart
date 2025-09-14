import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:ucigenda/core/di/service_locator.dart';
import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/modules/planning/domain/entities/work_plan.dart';
import 'package:ucigenda/modules/planning/domain/repositories/work_plan_repository.dart';

void main() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  late WorkPlanRepository repository;
  late Database db;

  final testWorkPlan = WorkPlan(
    workPlanId: 'wp-1',
    monthYear: '2025-09',
    status: WorkPlanStatus.active,
  );

  setUp(() async {
    setupServiceLocator();
    repository = getIt<WorkPlanRepository>();
    final dbRepo = getIt<DatabaseRepository>();
    db = await dbRepo.database;
    await db.delete('WorkPlans');
  });

  tearDown(() async {
    await db.delete('WorkPlans');
    await getIt.reset();
  });

  group('WorkPlanRepository', () {
    test('should insert and get a work plan by id', () async {
      await repository.insertWorkPlan(testWorkPlan);
      final result = await repository.getWorkPlanById('wp-1');
      expect(result, testWorkPlan);
    });

    test('should get all work plans', () async {
      final workPlan2 = testWorkPlan.copyWith(
        workPlanId: 'wp-2',
        monthYear: '2025-10',
      );
      await repository.insertWorkPlan(testWorkPlan);
      await repository.insertWorkPlan(workPlan2);

      final result = await repository.getWorkPlans();
      expect(result.length, 2);
    });

    test('should update a work plan', () async {
      await repository.insertWorkPlan(testWorkPlan);
      final updated = testWorkPlan.copyWith(status: WorkPlanStatus.closed);

      await repository.updateWorkPlan(updated);
      final result = await repository.getWorkPlanById('wp-1');

      expect(result, updated);
    });

    test('should delete a work plan', () async {
      await repository.insertWorkPlan(testWorkPlan);
      await repository.deleteWorkPlan('wp-1');
      final result = await repository.getWorkPlanById('wp-1');

      expect(result, isNull);
    });
  });
}

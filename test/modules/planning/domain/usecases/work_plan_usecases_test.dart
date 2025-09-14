import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/planning/domain/entities/work_plan.dart';
import 'package:ucigenda/modules/planning/domain/repositories/work_plan_repository.dart';
import 'package:ucigenda/modules/planning/domain/usecases/delete_work_plan.dart';
import 'package:ucigenda/modules/planning/domain/usecases/get_work_plan_by_id.dart';
import 'package:ucigenda/modules/planning/domain/usecases/get_work_plans.dart';
import 'package:ucigenda/modules/planning/domain/usecases/insert_work_plan.dart';
import 'package:ucigenda/modules/planning/domain/usecases/update_work_plan.dart';

import 'work_plan_usecases_test.mocks.dart';

@GenerateMocks([WorkPlanRepository])
void main() {
  late GetWorkPlanById getWorkPlanById;
  late GetWorkPlans getWorkPlans;
  late InsertWorkPlan insertWorkPlan;
  late UpdateWorkPlan updateWorkPlan;
  late DeleteWorkPlan deleteWorkPlan;
  late MockWorkPlanRepository mockWorkPlanRepository;

  setUp(() {
    mockWorkPlanRepository = MockWorkPlanRepository();
    getWorkPlanById = GetWorkPlanById(mockWorkPlanRepository);
    getWorkPlans = GetWorkPlans(mockWorkPlanRepository);
    insertWorkPlan = InsertWorkPlan(mockWorkPlanRepository);
    updateWorkPlan = UpdateWorkPlan(mockWorkPlanRepository);
    deleteWorkPlan = DeleteWorkPlan(mockWorkPlanRepository);
  });

  final tWorkPlan = WorkPlan(
    workPlanId: 'wp-1',
    monthYear: '2025-09',
    status: WorkPlanStatus.active,
  );

  group('WorkPlan Use Cases', () {
    test(
      'GetWorkPlanById should get a work plan from the repository',
      () async {
        when(
          mockWorkPlanRepository.getWorkPlanById(any),
        ).thenAnswer((_) async => tWorkPlan);

        final result = await getWorkPlanById('wp-1');

        expect(result, tWorkPlan);
        verify(mockWorkPlanRepository.getWorkPlanById('wp-1'));
        verifyNoMoreInteractions(mockWorkPlanRepository);
      },
    );

    test(
      'GetWorkPlans should get all work plans from the repository',
      () async {
        when(
          mockWorkPlanRepository.getWorkPlans(),
        ).thenAnswer((_) async => [tWorkPlan]);

        final result = await getWorkPlans();

        expect(result, [tWorkPlan]);
        verify(mockWorkPlanRepository.getWorkPlans());
        verifyNoMoreInteractions(mockWorkPlanRepository);
      },
    );

    test(
      'InsertWorkPlan should insert a work plan into the repository',
      () async {
        await insertWorkPlan(tWorkPlan);

        verify(mockWorkPlanRepository.insertWorkPlan(tWorkPlan));
        verifyNoMoreInteractions(mockWorkPlanRepository);
      },
    );

    test(
      'UpdateWorkPlan should update a work plan in the repository',
      () async {
        await updateWorkPlan(tWorkPlan);

        verify(mockWorkPlanRepository.updateWorkPlan(tWorkPlan));
        verifyNoMoreInteractions(mockWorkPlanRepository);
      },
    );

    test(
      'DeleteWorkPlan should delete a work plan from the repository',
      () async {
        await deleteWorkPlan('wp-1');

        verify(mockWorkPlanRepository.deleteWorkPlan('wp-1'));
        verifyNoMoreInteractions(mockWorkPlanRepository);
      },
    );
  });
}

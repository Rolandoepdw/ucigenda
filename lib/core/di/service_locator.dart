import 'package:get_it/get_it.dart';
import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/core/services/db/sqflite_database_repository.dart';
import 'package:ucigenda/core/utils/uuid_generator.dart';
import 'package:ucigenda/modules/planning/data/datasources/task_datasource.dart';
import 'package:ucigenda/modules/planning/data/datasources/task_local_datasource.dart';
import 'package:ucigenda/modules/planning/data/datasources/work_plan_datasource.dart';
import 'package:ucigenda/modules/planning/data/datasources/work_plan_local_datasource.dart';
import 'package:ucigenda/modules/planning/data/repositories/task_repository_impl.dart';
import 'package:ucigenda/modules/planning/data/repositories/work_plan_repository_impl.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';
import 'package:ucigenda/modules/planning/domain/repositories/work_plan_repository.dart';
import 'package:ucigenda/modules/planning/domain/services/task_generation_service.dart';
import 'package:ucigenda/modules/planning/domain/usecases/create_work_plan.dart';
import 'package:ucigenda/modules/planning/domain/usecases/get_work_plans.dart';
import 'package:ucigenda/modules/templates/data/datasources/recurrence_exception_datasource.dart';
import 'package:ucigenda/modules/templates/data/datasources/recurrence_exception_local_datasource.dart';
import 'package:ucigenda/modules/templates/data/datasources/task_template_datasource.dart';
import 'package:ucigenda/modules/templates/data/datasources/task_template_local_datasource.dart';
import 'package:ucigenda/modules/templates/data/repositories/recurrence_exception_repository_impl.dart';
import 'package:ucigenda/modules/templates/data/repositories/task_template_repository_impl.dart';
import 'package:ucigenda/modules/templates/domain/repositories/recurrence_exception_repository.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';
import 'package:ucigenda/modules/templates/domain/usecases/get_task_template_by_id.dart';
import 'package:ucigenda/modules/templates/domain/usecases/get_task_templates.dart';
import 'package:ucigenda/modules/templates/domain/usecases/insert_task_template.dart';
import 'package:ucigenda/modules/templates/domain/usecases/update_task_template.dart';
import 'package:ucigenda/modules/templates/presentation/blocs/task_template_form/task_template_form_cubit.dart';
import 'package:ucigenda/modules/templates/presentation/blocs/task_template_list/task_template_list_cubit.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  //----------------------------------------------------------------------- CORE
  getIt
    ..registerLazySingleton<DatabaseRepository>(
      () => SQFLiteDatabaseRepository.instance,
    )
    ..registerLazySingleton<UuidGenerator>(() => UuidGenerator())
    //-------------------------------------------------------- MODULE: TEMPLATES
    // Data
    ..registerLazySingleton<TaskTemplateDataSource>(
      () => TaskTemplateLocalDataSource(getIt()),
    )
    ..registerLazySingleton<TaskTemplateRepository>(
      () => TaskTemplateRepositoryImpl(getIt()),
    )
    ..registerLazySingleton<RecurrenceExceptionDataSource>(
      () => RecurrenceExceptionLocalDataSource(getIt()),
    )
    ..registerLazySingleton<RecurrenceExceptionRepository>(
      () => RecurrenceExceptionRepositoryImpl(getIt()),
    )
    // Domain
    ..registerLazySingleton<GetTaskTemplates>(() => GetTaskTemplates(getIt()))
    ..registerLazySingleton<GetTaskTemplateById>(
      () => GetTaskTemplateById(getIt()),
    )
    ..registerLazySingleton<InsertTaskTemplate>(
      () => InsertTaskTemplate(getIt()),
    )
    ..registerLazySingleton<UpdateTaskTemplate>(
      () => UpdateTaskTemplate(getIt()),
    )
    // Presentation
    ..registerFactory<TaskTemplateListCubit>(
      () => TaskTemplateListCubit(getTaskTemplatesUseCase: getIt()),
    )
    ..registerFactory<TaskTemplateFormCubit>(
      () => TaskTemplateFormCubit(
        getTaskTemplateById: getIt(),
        insertTaskTemplate: getIt(),
        updateTaskTemplate: getIt(),
      ),
    )
    //--------------------------------------------------------- MODULE: PLANNING
    // Data
    ..registerLazySingleton<TaskDataSource>(() => TaskLocalDataSource(getIt()))
    ..registerLazySingleton<TaskRepository>(() => TaskRepositoryImpl(getIt()))
    ..registerLazySingleton<WorkPlanDataSource>(
      () => WorkPlanLocalDataSource(getIt()),
    )
    ..registerLazySingleton<WorkPlanRepository>(
      () => WorkPlanRepositoryImpl(getIt()),
    )
    // Domain
    ..registerLazySingleton<TaskGenerationService>(
      () => TaskGenerationService(getIt(), getIt(), getIt()),
    )
    ..registerLazySingleton<GetWorkPlans>(() => GetWorkPlans(getIt()))
    ..registerLazySingleton<CreateWorkPlan>(
      () => CreateWorkPlan(getIt(), getIt(), getIt()),
    );
}

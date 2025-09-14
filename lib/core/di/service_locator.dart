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
import 'package:ucigenda/modules/templates/data/datasources/recurrence_exception_datasource.dart';
import 'package:ucigenda/modules/templates/data/datasources/recurrence_exception_local_datasource.dart';
import 'package:ucigenda/modules/templates/data/datasources/task_template_datasource.dart';
import 'package:ucigenda/modules/templates/data/datasources/task_template_local_datasource.dart';
import 'package:ucigenda/modules/templates/data/repositories/recurrence_exception_repository_impl.dart';
import 'package:ucigenda/modules/templates/data/repositories/task_template_repository_impl.dart';
import 'package:ucigenda/modules/templates/domain/repositories/recurrence_exception_repository.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  //----------------------------------------------------------------------- Core
  getIt
    ..registerLazySingleton<DatabaseRepository>(
      () => SQFLiteDatabaseRepository.instance,
    )
    //-------------------------------------------------------------------- Utils
    ..registerLazySingleton<UuidGenerator>(() => UuidGenerator())
    //------------------------------------------------------------ TaskTemplates
    ..registerLazySingleton<TaskTemplateDataSource>(
      () => TaskTemplateLocalDataSource(getIt()),
    )
    ..registerLazySingleton<TaskTemplateRepository>(
      () => TaskTemplateRepositoryImpl(getIt()),
    )
    //----------------------------------------------------- RecurrenceExceptions
    ..registerLazySingleton<RecurrenceExceptionDataSource>(
      () => RecurrenceExceptionLocalDataSource(getIt()),
    )
    ..registerLazySingleton<RecurrenceExceptionRepository>(
      () => RecurrenceExceptionRepositoryImpl(getIt()),
    )
    //-------------------------------------------------------------------- Tasks
    ..registerLazySingleton<TaskDataSource>(() => TaskLocalDataSource(getIt()))
    ..registerLazySingleton<TaskRepository>(() => TaskRepositoryImpl(getIt()))
    //---------------------------------------------------------------- WorkPlans
    ..registerLazySingleton<WorkPlanDataSource>(
      () => WorkPlanLocalDataSource(getIt()),
    )
    ..registerLazySingleton<WorkPlanRepository>(
      () => WorkPlanRepositoryImpl(getIt()),
    )
    //---------------------------------------------------------- Domain Services
    ..registerLazySingleton<TaskGenerationService>(
      () => TaskGenerationService(getIt(), getIt(), getIt()),
    );
}

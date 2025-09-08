import 'package:get_it/get_it.dart';
import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/core/services/db/sqflite_database_repository.dart';
import 'package:ucigenda/core/utils/uuid_generator.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  //----------------------------------------------------------------------- Core
  getIt
    ..registerLazySingleton<DatabaseRepository>(
      () => SQFLiteDatabaseRepository.instance,
    )
    //---------------------------------------------------------------------- Utils
    ..registerLazySingleton<UuidGenerator>(() => UuidGenerator());
}

import 'package:get_it/get_it.dart';
import '../../features/electrical_calculations/data/datasources/local_data_source.dart';
import '../../features/electrical_calculations/data/datasources/local_data_source_impl.dart';
import '../../features/electrical_calculations/data/repositories/electrical_repository_impl.dart';
import '../../features/electrical_calculations/domain/repositories/electrical_repository.dart';
import '../../features/electrical_calculations/domain/usecases/add_support.dart';
import '../../features/electrical_calculations/domain/usecases/delete_support.dart';
import '../../features/electrical_calculations/domain/usecases/get_supports.dart';
import '../../features/electrical_calculations/presentation/viewmodels/design_viewmodel.dart';
import '../../features/electrical_calculations/presentation/viewmodels/support_input_viewmodel.dart';

final sl = GetIt.instance;

/// Initialize all dependencies
Future<void> init() async {
  // ViewModels
  sl.registerFactory(
    () => DesignViewModel(
      getSupportsUseCase: sl(),
      deleteSupportUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => SupportInputViewModel(
      addSupportUseCase: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => AddSupport(sl()));
  sl.registerLazySingleton(() => GetSupports(sl()));
  sl.registerLazySingleton(() => DeleteSupport(sl()));

  // Repository
  sl.registerLazySingleton<ElectricalRepository>(
    () => ElectricalRepositoryImpl(
      localDataSource: sl(),
    ),
  );

  // Data Sources
  sl.registerLazySingleton<LocalDataSource>(
    () => LocalDataSourceImpl(),
  );
}

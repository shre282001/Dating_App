import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import 'data/datasources/user_remote_datasource.dart';
import 'data/repositories/user_repository.dart';
import 'domain/usecases/get_users_usecase.dart';
import 'presentation/blocs/home/home_bloc.dart';

final sl = GetIt.instance;

void setupDI() {
  // External
  sl.registerLazySingleton(() => http.Client());

  // Datasources
  sl.registerLazySingleton<UserRemoteDatasource>(
    () => UserRemoteDatasourceImpl(client: sl()),
  );

  // Repositories
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(remoteDatasource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetUsersUseCase(repository: sl()));

  // BLoCs
  sl.registerFactory(() => HomeBloc(getUsersUseCase: sl()));
}

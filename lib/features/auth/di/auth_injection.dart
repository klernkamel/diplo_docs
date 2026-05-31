import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../data/datasources/auth_remote_data_source.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

void initAuthDI() {
  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSource(sl<SupabaseClient>()));

  // Repositories
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));

  // BLoC (Factory потому что блоки лучше создавать заново при переоткрытии контекста фичи)
  sl.registerFactory(() => AuthBloc(sl(), sl()));
}

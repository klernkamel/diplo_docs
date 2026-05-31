import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/supabase_constants.dart';
import '../../features/auth/di/auth_injection.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/main/di/main_injection.dart';
import '../utils/logger.dart';
import '../utils/local_storage.dart';
import '../services/sync_service.dart';
import '../state/pinned_documents_cubit.dart';
import '../theme/theme_cubit.dart';

final sl = GetIt.instance;

Future<void> initDI() async {
  log.i('🚀 Начало инициализации DI...');

  // Инициализация Local Storage (Isar)
  log.i('📦 Инициализация локальной базы данных Isar...');
  final localDb = IsarDatabase();
  await localDb.init();
  sl.registerSingleton<IsarDatabase>(localDb);

  // Инициализация Supabase
  log.i('☁️ Подключение к Supabase...');
  await Supabase.initialize(
    url: SupabaseConstants.url,
    anonKey: SupabaseConstants.anonKey,
  );
  sl.registerSingleton<SupabaseClient>(Supabase.instance.client);

  // Инициализация модулей фич
  initAuthDI();
  await sl<AuthRepository>().syncCurrentUserProfile();
  initMainDI();

  // Инициализация persistent-настроек приложения
  final prefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(prefs);
  sl.registerFactory<ThemeCubit>(() => ThemeCubit(sl()));
  sl.registerFactory<PinnedDocumentsCubit>(() => PinnedDocumentsCubit(sl(), sl()));

  // Инициализация фоновой синхронизации
  log.i('🔄 Регистрация сервиса синхронизации...');
  sl.registerSingleton<SyncService>(SyncService(Connectivity(), sl(), sl()));

  log.i('✅ Все зависимости успешно внедрены, Supabase подключен!');
}

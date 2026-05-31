import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../../../../core/utils/logger.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> signInWithEmail({required String email, required String password}) async {
    try {
      await remoteDataSource.signInWithEmail(email, password);
      await remoteDataSource.ensureCurrentUserProfile(
        fallbackEmail: email,
      );
      log.i('Успешный вход по Email!');
    } catch (e, stackTrace) {
      log.e('Ошибка авторизации по Email', error: e, stackTrace: stackTrace);
      throw Exception('Не удалось войти по email: $e');
    }
  }

  @override
  Future<void> signUpWithEmail({
    required String name,
    required String surname,
    required String email,
    required String password,
  }) async {
    try {
      await remoteDataSource.signUpWithEmail(
        name: name,
        surname: surname,
        email: email,
        password: password,
      );
      log.i('Успешная регистрация по Email!');
    } catch (e, stackTrace) {
      log.e('Ошибка регистрации по Email', error: e, stackTrace: stackTrace);
      throw Exception('Не удалось зарегистрироваться: $e');
    }
  }

  @override
  Future<void> signInWithGoogle() async {
    try {
      await remoteDataSource.signInWithGoogle();
      // Для сценариев без редиректа синхронизируем профиль сразу.
      await remoteDataSource.ensureCurrentUserProfile();
      log.i('Редирект на Google прошел успешно!');
    } catch (e, stackTrace) {
      log.e('Ошибка авторизации через Google', error: e, stackTrace: stackTrace);
      throw Exception('Не удалось запустить Google Auth: $e');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await remoteDataSource.signOut();
    } catch (e) {
      log.e('Ошибка при выходе из системы', error: e);
    }
  }

  @override
  Future<void> syncCurrentUserProfile() async {
    try {
      await remoteDataSource.ensureCurrentUserProfile();
    } catch (e, stackTrace) {
      log.w(
        'Не удалось синхронизировать профиль текущего пользователя',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }
}

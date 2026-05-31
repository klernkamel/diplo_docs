abstract class AuthRepository {
  /// Авторизация через Email и Пароль
  Future<void> signInWithEmail({required String email, required String password});

  /// Регистрация через Email и Пароль + создание профиля в profiles
  Future<void> signUpWithEmail({
    required String name,
    required String surname,
    required String email,
    required String password,
  });
  
  /// Авторизация через Google (OAuth)
  Future<void> signInWithGoogle();

  /// Выход из аккаунта
  Future<void> signOut();

  /// Создает/обновляет профиль текущего авторизованного пользователя
  Future<void> syncCurrentUserProfile();
}

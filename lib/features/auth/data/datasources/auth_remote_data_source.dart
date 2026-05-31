import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/utils/logger.dart';

class AuthRemoteDataSource {
  final SupabaseClient supabaseClient;

  AuthRemoteDataSource(this.supabaseClient);

  Future<AuthResponse> signInWithEmail(String email, String password) async {
    log.i('Попытка входа по Email: $email');
    return supabaseClient.auth.signInWithPassword(email: email, password: password);
  }

  Future<AuthResponse> signUpWithEmail({
    required String name,
    required String surname,
    required String email,
    required String password,
  }) async {
    log.i('Попытка регистрации по Email: $email');
    final response = await supabaseClient.auth.signUp(
      email: email,
      password: password,
      data: {
        'name': name,
        'surname': surname,
        'display_name': '$name $surname',
      },
    );

    final hasActiveSession = response.session != null || supabaseClient.auth.currentUser != null;
    if (hasActiveSession) {
      await ensureCurrentUserProfile(
        fallbackName: name,
        fallbackSurname: surname,
        fallbackEmail: email,
      );
    } else {
      log.i(
        'После регистрации сессия не создана (вероятно включен email confirmation). '
        'Профиль будет создан/обновлен при первом входе.',
      );
    }

    return response;
  }

  Future<bool> signInWithGoogle() async {
    log.i('Попытка входа через Google OAuth');
    return supabaseClient.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: 'io.supabase.diplodocs://login-callback/',
    );
  }

  Future<void> signOut() async {
    log.i('Выход пользователя');
    return supabaseClient.auth.signOut();
  }

  Future<void> ensureCurrentUserProfile({
    String? fallbackName,
    String? fallbackSurname,
    String? fallbackEmail,
  }) async {
    final user = supabaseClient.auth.currentUser;
    if (user == null) {
      return;
    }

    final metadata = user.userMetadata ?? const <String, dynamic>{};
    final fullNameRaw = (metadata['full_name'] ?? metadata['name'])?.toString();
    final fullName = (fullNameRaw == null || fullNameRaw.trim().isEmpty)
        ? null
        : fullNameRaw.trim();

    String? givenName = fallbackName?.trim();
    String? familyName = fallbackSurname?.trim();

    if (givenName == null || givenName.isEmpty) {
      final raw = metadata['given_name']?.toString().trim();
      if (raw != null && raw.isNotEmpty) {
        givenName = raw;
      }
    }

    if (givenName == null || givenName.isEmpty) {
      final raw = metadata['name']?.toString().trim();
      if (raw != null && raw.isNotEmpty) {
        givenName = raw;
      }
    }

    if ((familyName == null || familyName.isEmpty) && fullName != null) {
      final parts = fullName.split(RegExp(r'\s+'));
      if (parts.isNotEmpty && (givenName == null || givenName.isEmpty)) {
        givenName = parts.first;
      }
      if (parts.length > 1) {
        familyName = parts.sublist(1).join(' ');
      }
    }

    if (familyName == null || familyName.isEmpty) {
      final rawSurname = metadata['surname']?.toString().trim();
      if (rawSurname != null && rawSurname.isNotEmpty) {
        familyName = rawSurname;
      }
    }

    if (familyName == null || familyName.isEmpty) {
      final raw = metadata['family_name']?.toString().trim();
      if (raw != null && raw.isNotEmpty) {
        familyName = raw;
      }
    }

    final email =
        fallbackEmail?.trim().isNotEmpty == true
            ? fallbackEmail!.trim()
            : (user.email?.trim() ??
                metadata['email']?.toString().trim() ??
                '');

    if (givenName == null || givenName.isEmpty) {
      if (email.isNotEmpty && email.contains('@')) {
        givenName = email.split('@').first;
      } else {
        givenName = 'User';
      }
    }

    familyName ??= '';

    await supabaseClient.from('profiles').upsert({
      'id': user.id,
      'name': givenName,
      'surname': familyName,
    });
  }
}

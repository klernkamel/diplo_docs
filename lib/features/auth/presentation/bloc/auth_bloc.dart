import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../../core/utils/api_result.dart';
import '../../../../core/utils/local_storage.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;
  final IsarDatabase _isarDatabase;

  AuthBloc(this._authRepository, this._isarDatabase) : super(const AuthState()) {
    on<LoginWithEmailEvent>(_onLoginWithEmail);
    on<RegisterWithEmailEvent>(_onRegisterWithEmail);
    on<LoginWithGoogleEvent>(_onLoginWithGoogle);
    on<LogoutEvent>(_onLogout);
  }

  Future<void> _onLoginWithEmail(LoginWithEmailEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(
      loginResult: const ApiResult.loading(),
      activeProvider: AuthProviderType.email,
    ));
    try {
      await _authRepository.signInWithEmail(email: event.email, password: event.password);
      emit(state.copyWith(loginResult: const ApiResult.data(null)));
      event.onComplete?.call();
    } catch (e) {
      emit(state.copyWith(loginResult: ApiResult.error(e.toString())));
    }
  }

  Future<void> _onLoginWithGoogle(LoginWithGoogleEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(
      loginResult: const ApiResult.loading(),
      activeProvider: AuthProviderType.google,
    ));
    try {
      await _authRepository.signInWithGoogle();
      emit(state.copyWith(loginResult: const ApiResult.data(null)));
      event.onComplete?.call();
    } catch (e) {
      emit(state.copyWith(loginResult: ApiResult.error(e.toString())));
    }
  }

  Future<void> _onRegisterWithEmail(
    RegisterWithEmailEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(
      registerResult: const ApiResult.loading(),
      activeProvider: AuthProviderType.email,
    ));
    try {
      await _authRepository.signUpWithEmail(
        name: event.name,
        surname: event.surname,
        email: event.email,
        password: event.password,
      );
      emit(state.copyWith(registerResult: const ApiResult.data(null)));
      event.onComplete?.call();
    } catch (e) {
      emit(state.copyWith(registerResult: ApiResult.error(e.toString())));
    }
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(
      loginResult: const ApiResult.loading(),
      activeProvider: AuthProviderType.none,
    ));
    try {
      await _authRepository.signOut();
      await _isarDatabase.clearAll(); // Очистка локальной базы при выходе
      emit(state.copyWith(loginResult: const ApiResult.init()));
      event.onComplete?.call();
    } catch (e) {
      emit(state.copyWith(loginResult: ApiResult.error(e.toString())));
    }
  }
}

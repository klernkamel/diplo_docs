import 'package:equatable/equatable.dart';
import '../../../../core/utils/api_result.dart';

enum AuthProviderType { none, email, google }

class AuthState extends Equatable {
  final ApiResult<void> loginResult;
  final ApiResult<void> registerResult;
  final AuthProviderType activeProvider;

  const AuthState({
    this.loginResult = const ApiResult.init(),
    this.registerResult = const ApiResult.init(),
    this.activeProvider = AuthProviderType.none,
  });

  AuthState copyWith({
    ApiResult<void>? loginResult,
    ApiResult<void>? registerResult,
    AuthProviderType? activeProvider,
  }) {
    return AuthState(
      loginResult: loginResult ?? this.loginResult,
      registerResult: registerResult ?? this.registerResult,
      activeProvider: activeProvider ?? this.activeProvider,
    );
  }

  @override
  List<Object?> get props => [loginResult, registerResult, activeProvider];
}



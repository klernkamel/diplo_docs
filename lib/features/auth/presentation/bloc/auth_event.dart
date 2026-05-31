import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class LoginWithEmailEvent extends AuthEvent {
  final String email;
  final String password;
  final void Function()? onComplete;

  const LoginWithEmailEvent(this.email, this.password, {this.onComplete});

  @override
  List<Object?> get props => [email, password, onComplete];
}

class LoginWithGoogleEvent extends AuthEvent {
  final void Function()? onComplete;

  const LoginWithGoogleEvent({this.onComplete});

  @override
  List<Object?> get props => [onComplete];
}

class RegisterWithEmailEvent extends AuthEvent {
  final String name;
  final String surname;
  final String email;
  final String password;
  final void Function()? onComplete;

  const RegisterWithEmailEvent({
    required this.name,
    required this.surname,
    required this.email,
    required this.password,
    this.onComplete,
  });

  @override
  List<Object?> get props => [name, surname, email, password, onComplete];
}

class LogoutEvent extends AuthEvent {
  final void Function()? onComplete;

  const LogoutEvent({this.onComplete});

  @override
  List<Object?> get props => [onComplete];
}

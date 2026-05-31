import 'package:equatable/equatable.dart';

class UserProfileEntity extends Equatable {
  const UserProfileEntity({
    required this.fullName,
    required this.email,
  });

  final String fullName;
  final String email;

  @override
  List<Object?> get props => [fullName, email];
}

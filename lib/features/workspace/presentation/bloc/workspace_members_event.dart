import 'package:equatable/equatable.dart';

abstract class WorkspaceMembersEvent extends Equatable {
  const WorkspaceMembersEvent();
  @override
  List<Object?> get props => [];
}

class FetchMembersEvent extends WorkspaceMembersEvent {}

class InviteMemberEvent extends WorkspaceMembersEvent {
  final String email;
  final String role;
  const InviteMemberEvent(this.email, this.role);
  @override
  List<Object?> get props => [email, role];
}

class RemoveMemberEvent extends WorkspaceMembersEvent {
  final String userId;
  const RemoveMemberEvent(this.userId);
  @override
  List<Object?> get props => [userId];
}

class UpdateMemberRoleEvent extends WorkspaceMembersEvent {
  final String userId;
  final String role;
  const UpdateMemberRoleEvent(this.userId, this.role);
  @override
  List<Object?> get props => [userId, role];
}

import 'package:equatable/equatable.dart';
import '../../domain/entities/workspace_entity.dart';
import '../../domain/entities/user_profile_entity.dart';

abstract class MainEvent extends Equatable {
  const MainEvent();
  @override
  List<Object?> get props => [];
}

class MainInitEvent extends MainEvent {}

class CurrentUserProfileUpdatedEvent extends MainEvent {
  final UserProfileEntity profile;
  const CurrentUserProfileUpdatedEvent(this.profile);

  @override
  List<Object?> get props => [profile];
}

class CurrentUserProfileErrorEvent extends MainEvent {
  final String message;
  const CurrentUserProfileErrorEvent(this.message);

  @override
  List<Object?> get props => [message];
}

class LoadDashboardMetricsEvent extends MainEvent {}

class DocumentsCountUpdatedEvent extends MainEvent {
  final int count;
  const DocumentsCountUpdatedEvent(this.count);

  @override
  List<Object?> get props => [count];
}

class AuthSessionChangedEvent extends MainEvent {
  final bool hasSession;
  const AuthSessionChangedEvent(this.hasSession);

  @override
  List<Object?> get props => [hasSession];
}

class CreateWorkspaceEvent extends MainEvent {
  final String title;
  final String? description;
  final void Function()? onComplete;

  const CreateWorkspaceEvent(this.title, {this.description, this.onComplete});

  @override
  List<Object?> get props => [title, description, onComplete];
}

class DeleteWorkspaceEvent extends MainEvent {
  final String workspaceId;
  const DeleteWorkspaceEvent(this.workspaceId);
  @override
  List<Object?> get props => [workspaceId];
}

class UpdateWorkspaceStatusEvent extends MainEvent {
  final String workspaceId;
  final String status;
  const UpdateWorkspaceStatusEvent(this.workspaceId, this.status);
  @override
  List<Object?> get props => [workspaceId, status];
}

class WorkspacesUpdatedEvent extends MainEvent {
  final List<WorkspaceEntity> workspaces;
  const WorkspacesUpdatedEvent(this.workspaces);
  
  @override
  List<Object?> get props => [workspaces];
}

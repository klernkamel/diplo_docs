import 'package:equatable/equatable.dart';

class WorkspaceMemberEntity extends Equatable {
  final String id;
  final String workspaceId;
  final String userId;
  final String email;
  final String role; // 'viewer', 'editor', 'admin'
  final DateTime createdAt;

  const WorkspaceMemberEntity({
    required this.id,
    required this.workspaceId,
    required this.userId,
    required this.email,
    required this.role,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, workspaceId, userId, email, role, createdAt];
}

import '../../../domain/entities/workspace_member_entity.dart';

class WorkspaceMemberModel {
  final String id;
  final String workspaceId;
  final String userId;
  final String email;
  final String role;
  final DateTime createdAt;

  WorkspaceMemberModel({
    required this.id,
    required this.workspaceId,
    required this.userId,
    required this.email,
    required this.role,
    required this.createdAt,
  });

  factory WorkspaceMemberModel.fromJson(Map<String, dynamic> json) {
    // В Supabase auth.users email нам придётся "подтянуть" в ответе или RPC (но пока оставим так). 
    // Если нужно, email будет приходить из join или view.
    return WorkspaceMemberModel(
      id: json['id'] as String,
      workspaceId: json['workspace_id'] as String,
      userId: json['user_id'] as String,
      email: json['email'] as String? ?? 'user@domain.com', // Возможный fallback
      role: json['role'] as String,
      createdAt: DateTime.parse(json['created_at'] as String).toLocal(),
    );
  }

  WorkspaceMemberEntity toEntity() {
    return WorkspaceMemberEntity(
      id: id,
      workspaceId: workspaceId,
      userId: userId,
      email: email,
      role: role,
      createdAt: createdAt,
    );
  }
}

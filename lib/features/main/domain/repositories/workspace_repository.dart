import '../entities/workspace_entity.dart';
import '../entities/workspace_member_entity.dart';
import '../entities/user_profile_entity.dart';

abstract class WorkspaceRepository {
  /// Получает горячий поток рабочих пространств прямо из локальной БД
  Stream<List<WorkspaceEntity>> watchWorkspaces();
  
  /// Принудительно скачивает новые данные с сервера в локальную БД
  Future<void> syncWorkspacesFromServer();
  
  /// Создает новое пространство, сразу пишет в Isar и отправляет в Supabase
  Future<void> createWorkspace({required String title, String? description});

  Future<void> updateWorkspaceStatus(String workspaceId, String status);
  Future<void> deleteWorkspace(String workspaceId);

  // Участники (Коллаборация)
  Future<List<WorkspaceMemberEntity>> fetchMembers(String workspaceId);
  Future<void> inviteMember(String workspaceId, String email, String role);
  Future<void> removeMember(String workspaceId, String userId);
  Future<void> updateMemberRole(String workspaceId, String userId, String role);

  Future<UserProfileEntity> fetchCurrentUserProfile();
  Stream<UserProfileEntity> watchCurrentUserProfile();
  Future<int> fetchDocumentsCount();
}

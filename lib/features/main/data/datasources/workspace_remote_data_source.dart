import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/remote/workspace_model.dart';
import '../../../../core/utils/logger.dart';

class WorkspaceRemoteDataSource {
  final SupabaseClient _supabase;

  WorkspaceRemoteDataSource(this._supabase);

  Future<List<WorkspaceModel>> getWorkspaces() async {
    log.i('Получение Workspaces с сервера Supabase...');
    final response = await _supabase.rpc('get_user_workspaces');
    return (response as List).map((e) => WorkspaceModel.fromJson(e)).toList();
  }

  Future<WorkspaceModel> createWorkspace(Map<String, dynamic> data) async {
    log.i('Отправка нового Workspace на сервер...');
    final response = await _supabase.from('workspaces').insert(data).select().single();
    return WorkspaceModel.fromJson(response);
  }

  Future<void> updateWorkspace(String id, Map<String, dynamic> data) async {
    log.i('Обновление Workspace на сервере...');
    await _supabase.from('workspaces').update(data).eq('id', id);
  }

  Future<void> deleteWorkspace(String id) async {
    log.i('Безвозвратное удаление Workspace на сервере...');
    await _supabase.from('workspaces').delete().eq('id', id);
  }

  // --- Коллаборация --- //

  Future<List<dynamic>> getMembers(String workspaceId) async {
    log.i('Получение списка участников через RPC...');
    final response = await _supabase.rpc('get_workspace_members', params: {
      'p_workspace_id': workspaceId
    });
    return response as List<dynamic>;
  }

  Future<Map<String, dynamic>> inviteMember(String workspaceId, String email, String role) async {
    log.i('Приглашение $email в workspace...');
    final response = await _supabase.rpc('invite_user_by_email', params: {
      'p_workspace_id': workspaceId,
      'p_email': email,
      'p_role': role,
    });
    return response as Map<String, dynamic>;
  }

  Future<void> removeMember(String workspaceId, String userId) async {
    log.i('Удаление участника $userId...');
    await _supabase
        .from('workspace_members')
        .delete()
        .match({'workspace_id': workspaceId, 'user_id': userId});
  }

  Future<void> updateMemberRole(String workspaceId, String userId, String role) async {
    log.i('Смена роли участника...');
    await _supabase
        .from('workspace_members')
        .update({'role': role})
        .match({'workspace_id': workspaceId, 'user_id': userId});
  }

  Future<Map<String, dynamic>?> getCurrentUserProfile() async {
    final user = _supabase.auth.currentUser;
    if (user == null) {
      return null;
    }

    final row = await _supabase
        .from('profiles')
        .select('name,surname')
        .eq('id', user.id)
        .maybeSingle();
    return row;
  }

  Stream<Map<String, dynamic>?> watchCurrentUserProfile() {
    final user = _supabase.auth.currentUser;
    if (user == null) {
      return Stream.value(null);
    }

    return _supabase
        .from('profiles')
        .stream(primaryKey: ['id'])
        .eq('id', user.id)
        .map((rows) => rows.isEmpty ? null : rows.first);
  }

  Future<int> getDocumentsCount() async {
    final response = await _supabase.from('documents').select('id');
    return (response as List).length;
  }
}

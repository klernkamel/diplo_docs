import 'dart:async';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/workspace_entity.dart';
import '../../domain/entities/workspace_member_entity.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../../domain/repositories/workspace_repository.dart';
import '../datasources/workspace_remote_data_source.dart';
import '../../../../core/utils/logger.dart';

class WorkspaceRepositoryWebImpl implements WorkspaceRepository {
  WorkspaceRepositoryWebImpl(this._remoteDS);

  final WorkspaceRemoteDataSource _remoteDS;
  final StreamController<List<WorkspaceEntity>> _controller =
      StreamController<List<WorkspaceEntity>>.broadcast();

  List<WorkspaceEntity> _cache = const [];
  bool _loaded = false;

  @override
  Stream<List<WorkspaceEntity>> watchWorkspaces() {
    if (!_loaded) {
      unawaited(syncWorkspacesFromServer());
    }
    return _controller.stream;
  }

  @override
  Future<void> syncWorkspacesFromServer() async {
    try {
      final remoteModels = await _remoteDS.getWorkspaces();
      _cache = remoteModels.map((m) => m.toEntity()).toList();
      _loaded = true;
      _controller.add(_cache);
    } catch (e) {
      log.e('Ошибка синхронизации Workspaces (web-only): $e');
      rethrow;
    }
  }

  @override
  Future<void> createWorkspace({
    required String title,
    String? description,
  }) async {
    await _remoteDS.createWorkspace({
      'title': title,
      'description': description,
    });
    await syncWorkspacesFromServer();
  }

  @override
  Future<void> updateWorkspaceStatus(String workspaceId, String status) async {
    await _remoteDS.updateWorkspace(workspaceId, {'status': status});
    await syncWorkspacesFromServer();
  }

  @override
  Future<void> deleteWorkspace(String workspaceId) async {
    await _remoteDS.deleteWorkspace(workspaceId);
    await syncWorkspacesFromServer();
  }

  @override
  Future<List<WorkspaceMemberEntity>> fetchMembers(String workspaceId) async {
    final rawData = await _remoteDS.getMembers(workspaceId);
    return rawData.map((json) {
      return WorkspaceMemberEntity(
        id: json['id'],
        workspaceId: json['workspace_id'],
        userId: json['user_id'],
        email: json['email'] ?? 'unknown',
        role: json['role'],
        createdAt: DateTime.parse(json['created_at']).toLocal(),
      );
    }).toList();
  }

  @override
  Future<void> inviteMember(String workspaceId, String email, String role) {
    return _remoteDS.inviteMember(workspaceId, email, role);
  }

  @override
  Future<void> removeMember(String workspaceId, String userId) {
    return _remoteDS.removeMember(workspaceId, userId);
  }

  @override
  Future<void> updateMemberRole(
    String workspaceId,
    String userId,
    String role,
  ) {
    return _remoteDS.updateMemberRole(workspaceId, userId, role);
  }

  @override
  Future<UserProfileEntity> fetchCurrentUserProfile() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) {
      return const UserProfileEntity(
        fullName: 'Гость',
        email: 'Нет активной сессии',
      );
    }

    final row = await _remoteDS.getCurrentUserProfile();
    return _mapToUserProfile(row, user);
  }

  @override
  Stream<UserProfileEntity> watchCurrentUserProfile() async* {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) {
      yield const UserProfileEntity(
        fullName: 'Гость',
        email: 'Нет активной сессии',
      );
      return;
    }

    yield await fetchCurrentUserProfile();
    yield* _remoteDS
        .watchCurrentUserProfile()
        .map((row) => _mapToUserProfile(row, user));
  }

  @override
  Future<int> fetchDocumentsCount() {
    return _remoteDS.getDocumentsCount();
  }

  UserProfileEntity _mapToUserProfile(Map<String, dynamic>? row, User user) {
    final metadata = user.userMetadata ?? const <String, dynamic>{};
    final dbName = (row?['name'] as String?)?.trim();
    final dbSurname = (row?['surname'] as String?)?.trim();
    final dbEmail = (row?['email'] as String?)?.trim();

    final givenName = (dbName?.isNotEmpty == true)
        ? dbName!
        : (metadata['given_name']?.toString().trim().isNotEmpty == true
            ? metadata['given_name'].toString().trim()
            : null);
    final surname = (dbSurname?.isNotEmpty == true)
        ? dbSurname!
        : (metadata['family_name']?.toString().trim().isNotEmpty == true
            ? metadata['family_name'].toString().trim()
            : '');

    final fullName = [
      if (givenName != null) givenName,
      if (surname.isNotEmpty) surname,
    ].join(' ').trim();
    final fallbackName = metadata['full_name']?.toString().trim();

    return UserProfileEntity(
      fullName: fullName.isNotEmpty
          ? fullName
          : ((fallbackName != null && fallbackName.isNotEmpty)
              ? fallbackName
              : 'Пользователь'),
      email: (dbEmail != null && dbEmail.isNotEmpty) ? dbEmail : (user.email ?? ''),
    );
  }
}

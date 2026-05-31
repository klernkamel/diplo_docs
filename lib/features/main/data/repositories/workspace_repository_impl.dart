import 'package:uuid/uuid.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/repositories/workspace_repository.dart';
import '../../domain/entities/workspace_entity.dart';
import '../../domain/entities/workspace_member_entity.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../datasources/workspace_local_data_source.dart';
import '../datasources/workspace_remote_data_source.dart';
import '../models/local/workspace_isar.dart';
import '../models/local/mutation_queue_isar.dart';
import '../../../../core/utils/logger.dart';

class WorkspaceRepositoryImpl implements WorkspaceRepository {
  final WorkspaceLocalDataSource _localDS;
  final WorkspaceRemoteDataSource _remoteDS;
  final Uuid _uuid = const Uuid();

  WorkspaceRepositoryImpl(this._localDS, this._remoteDS);

  @override
  Stream<List<WorkspaceEntity>> watchWorkspaces() {
    return _localDS.watchWorkspaces().map((isars) {
      return isars.map((isar) => WorkspaceEntity(
        id: isar.syncId,
        title: isar.title,
        description: isar.description,
        ownerId: isar.ownerId,
        createdAt: isar.createdAt,
        isSynced: isar.isSynced,
      )).toList();
    });
  }

  @override
  Future<void> syncWorkspacesFromServer() async {
    try {
      final remoteModels = await _remoteDS.getWorkspaces();
      final isars = remoteModels.map((m) {
        return WorkspaceIsar()
          ..syncId = m.id
          ..title = m.title
          ..description = m.description
          ..ownerId = m.ownerId
          ..createdAt = m.createdAt
          ..updatedAt = DateTime.now() // локальное время обновления
          ..isSynced = true;
      }).toList();
      await _localDS.saveWorkspaces(isars);
      log.i('Успешно синхронизировано ${isars.length} рабочих пространств.');
    } catch (e) {
      log.e('Ошибка при получении Workspaces с сервера: $e');
      rethrow;
    }
  }

  @override
  Future<void> createWorkspace({required String title, String? description}) async {
    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null) throw Exception('Пользователь не авторизован');

    final newId = _uuid.v4();
    final now = DateTime.now();

    // 1. Создаем и сохраняем локально, статус isSynced = false
    final localDoc = WorkspaceIsar()
      ..syncId = newId
      ..title = title
      ..description = description
      ..ownerId = userId
      ..createdAt = now
      ..updatedAt = now
      ..isSynced = false;
      
    await _localDS.saveWorkspace(localDoc);

    // 2. Сразу же пробуем отправить на сервер
    try {
      final payload = {
        'id': newId,
        'title': title,
        'description': description,
        'owner_id': userId,
      };
      
      await _remoteDS.createWorkspace(payload);
      
      // Если успешно, обновляем флаг синхронизации
      localDoc.isSynced = true;
      await _localDS.saveWorkspace(localDoc);
      log.i('✅ Workspace успешно отправлен на сервер Supabase!');
    } catch (e) {
      log.w('Не удалось сразу отправить на сервер. Будет отправлено позже. $e');
      // Здесь позже добавим логику в MutationQueueIsar
    }
  }

  @override
  Future<void> updateWorkspaceStatus(String workspaceId, String status) async {
    final localDoc = await _localDS.getWorkspaceBySyncId(workspaceId);
    if (localDoc == null) return;

    localDoc.status = status;
    localDoc.updatedAt = DateTime.now();
    localDoc.isSynced = false;
    await _localDS.saveWorkspace(localDoc);

    try {
      await _remoteDS.updateWorkspace(workspaceId, {'status': status, 'updated_at': DateTime.now().toIso8601String()});
      localDoc.isSynced = true;
      await _localDS.saveWorkspace(localDoc);
    } catch (e) {
      log.w('Ошибка синхронизации статуса: $e');
    }
  }

  @override
  Future<void> deleteWorkspace(String workspaceId) async {
    await _localDS.deleteWorkspace(workspaceId);
    try {
      await _remoteDS.deleteWorkspace(workspaceId);
      log.i('✅ Workspace удален с сервера');
    } catch (e) {
      log.w('Удаление на сервере завершилось ошибкой, отправляем в очередь: $e');
      final mutation = MutationQueueIsar()
        ..createdAt = DateTime.now()
        ..operationType = 'delete'
        ..tableName = 'workspaces'
        ..syncId = workspaceId
        ..payload = '{}'
        ..status = 'pending';
      await _localDS.saveMutation(mutation);
    }
  }

  // --- УЧАСТНИКИ (Коллаборация) --- //

  @override
  Future<List<WorkspaceMemberEntity>> fetchMembers(String workspaceId) async {
    // В идеале тоже кэшировать в Isar, но пока ходим напрямую в сеть
    try {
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
    } catch (e) {
      log.e('Ошибка при загрузке участников: $e');
      return [];
    }
  }

  @override
  Future<void> inviteMember(String workspaceId, String email, String role) async {
    await _remoteDS.inviteMember(workspaceId, email, role);
  }

  @override
  Future<void> removeMember(String workspaceId, String userId) async {
    await _remoteDS.removeMember(workspaceId, userId);
  }

  @override
  Future<void> updateMemberRole(String workspaceId, String userId, String role) async {
    await _remoteDS.updateMemberRole(workspaceId, userId, role);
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

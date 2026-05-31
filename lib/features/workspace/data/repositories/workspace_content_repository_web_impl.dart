import 'dart:async';
import 'dart:convert';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/utils/logger.dart';
import '../../../document/domain/entities/document_entity.dart';
import '../../domain/entities/folder_entity.dart';
import '../../domain/repositories/workspace_content_repository.dart';
import '../datasources/workspace_content_remote_data_source.dart';

class WorkspaceContentRepositoryWebImpl implements WorkspaceContentRepository {
  WorkspaceContentRepositoryWebImpl(this._remoteDS, this._supabase);

  final WorkspaceContentRemoteDataSource _remoteDS;
  final SupabaseClient _supabase;

  final Map<String, StreamController<List<FolderEntity>>> _folderControllers = {};
  final Map<String, StreamController<List<DocumentEntity>>> _documentControllers = {};
  final Map<String, List<FolderEntity>> _folderCache = {};
  final Map<String, List<DocumentEntity>> _documentCache = {};

  final Map<String, List<String>> _pendingDeltaBuffers = {};
  final Map<String, Timer> _syncTimers = {};

  String _folderKey(String workspaceId, String? parentFolderId) =>
      '$workspaceId::${parentFolderId ?? 'root'}';
  String _documentKey(String workspaceId, String? folderId) =>
      '$workspaceId::${folderId ?? 'root'}';

  @override
  Stream<List<FolderEntity>> watchFolders(
    String workspaceId, {
    String? parentFolderId,
  }) {
    final key = _folderKey(workspaceId, parentFolderId);
    final controller = _folderControllers.putIfAbsent(
      key,
      () => StreamController<List<FolderEntity>>.broadcast(),
    );
    if (_folderCache.containsKey(key)) {
      controller.add(_folderCache[key]!);
    } else {
      unawaited(syncFoldersFromServer(workspaceId));
    }
    return controller.stream;
  }

  @override
  Stream<List<DocumentEntity>> watchDocuments(
    String workspaceId, {
    String? folderId,
  }) {
    final key = _documentKey(workspaceId, folderId);
    final controller = _documentControllers.putIfAbsent(
      key,
      () => StreamController<List<DocumentEntity>>.broadcast(),
    );
    if (_documentCache.containsKey(key)) {
      controller.add(_documentCache[key]!);
    } else {
      unawaited(syncDocumentsFromServer(workspaceId));
    }
    return controller.stream;
  }

  @override
  Future<void> syncFoldersFromServer(String workspaceId) async {
    final remotes = await _remoteDS.getFolders(workspaceId);
    final entities = remotes
        .map(
          (m) => FolderEntity(
            id: m.id,
            title: m.title,
            workspaceId: m.workspaceId,
            parentFolderId: m.parentFolderId,
            iconName: m.iconName,
            colorHex: m.colorHex,
            status: m.status,
            createdAt: m.createdAt,
            isSynced: true,
          ),
        )
        .toList();

    for (final entry in _folderControllers.entries) {
      if (!entry.key.startsWith('$workspaceId::')) {
        continue;
      }
      final parentPart = entry.key.split('::').last;
      final parent = parentPart == 'root' ? null : parentPart;
      final filtered = entities
          .where((f) => f.parentFolderId == parent)
          .toList();
      _folderCache[entry.key] = filtered;
      entry.value.add(filtered);
    }
  }

  @override
  Future<void> syncDocumentsFromServer(String workspaceId) async {
    final remotes = await _remoteDS.getDocuments(workspaceId);
    final entities = remotes
        .map(
          (m) => DocumentEntity(
            id: m.id,
            title: m.title,
            workspaceId: m.workspaceId,
            folderId: m.folderId,
            authorId: m.authorId,
            status: m.status,
            metadata: m.metadata,
            content: m.content,
            createdAt: m.createdAt,
            isSynced: true,
          ),
        )
        .toList();

    for (final entry in _documentControllers.entries) {
      if (!entry.key.startsWith('$workspaceId::')) {
        continue;
      }
      final folderPart = entry.key.split('::').last;
      final folderId = folderPart == 'root' ? null : folderPart;
      final filtered = entities.where((d) => d.folderId == folderId).toList();
      _documentCache[entry.key] = filtered;
      entry.value.add(filtered);
    }
  }

  @override
  Future<void> createFolder({
    required String title,
    required String workspaceId,
    String? parentFolderId,
  }) async {
    await _remoteDS.createFolder({
      'title': title,
      'workspace_id': workspaceId,
      'parent_folder_id': parentFolderId,
    });
    await syncFoldersFromServer(workspaceId);
  }

  @override
  Future<void> createDocument({
    required String title,
    required String workspaceId,
    String? folderId,
    String? content,
  }) async {
    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('Пользователь не авторизован');
    }

    await _remoteDS.createDocument({
      'title': title,
      'workspace_id': workspaceId,
      'folder_id': folderId,
      'author_id': userId,
      'status': 'draft',
      'content': content != null ? jsonDecode(content) : null,
    });
    await syncDocumentsFromServer(workspaceId);
  }

  @override
  Future<DocumentEntity?> getDocumentById(String documentId) async {
    final remote = await _remoteDS.getDocumentById(documentId);
    if (remote == null) {
      return null;
    }
    return DocumentEntity(
      id: remote.id,
      title: remote.title,
      workspaceId: remote.workspaceId,
      folderId: remote.folderId,
      authorId: remote.authorId,
      status: remote.status,
      metadata: remote.metadata,
      content: remote.content,
      createdAt: remote.createdAt,
      isSynced: true,
    );
  }

  @override
  Future<void> updateDocument(DocumentEntity document) async {
    await _remoteDS.updateDocument(document.id, {
      'title': document.title,
      'content': jsonDecode(document.content),
      'updated_at': DateTime.now().toIso8601String(),
    });
    await syncDocumentsFromServer(document.workspaceId);
  }

  @override
  Future<void> updateFolderStatus(String folderId, String status) async {
    await _remoteDS.updateFolder(folderId, {'status': status});
  }

  @override
  Future<void> deleteFolder(String folderId) async {
    final folder = await _resolveFolder(folderId);
    await _remoteDS.deleteFolder(folderId);
    if (folder != null) {
      await syncFoldersFromServer(folder.workspaceId);
      await syncDocumentsFromServer(folder.workspaceId);
    }
  }

  @override
  Future<void> updateDocumentStatus(String documentId, String status) async {
    final document = await getDocumentById(documentId);
    await _remoteDS.updateDocument(documentId, {'status': status});
    if (document != null) {
      await syncDocumentsFromServer(document.workspaceId);
    }
  }

  @override
  Future<void> deleteDocument(String documentId) async {
    final document = await getDocumentById(documentId);
    await _remoteDS.deleteDocument(documentId);
    if (document != null) {
      await syncDocumentsFromServer(document.workspaceId);
    }
  }

  @override
  void updateDocumentContentDelta(String documentId, String diffDeltaJson) {
    _pendingDeltaBuffers.putIfAbsent(documentId, () => []);
    _pendingDeltaBuffers[documentId]!.add(diffDeltaJson);

    _syncTimers[documentId]?.cancel();
    _syncTimers[documentId] = Timer(const Duration(seconds: 2), () async {
      final buffered = _pendingDeltaBuffers.remove(documentId);
      if (buffered == null || buffered.isEmpty) {
        return;
      }

      try {
        final payload = buffered.map((json) => jsonDecode(json)).toList();
        final res = await _supabase.functions.invoke(
          'sync_document',
          body: {
            'document_id': documentId,
            'diff_deltas': payload,
          },
        );
        if (res.status != 200) {
          log.w('Ошибка sync_document для $documentId: ${res.status}');
          return;
        }
        final doc = await getDocumentById(documentId);
        if (doc != null) {
          await syncDocumentsFromServer(doc.workspaceId);
        }
      } catch (e) {
        log.w('Ошибка отправки дельт (web-only): $e');
      }
    });
  }

  Future<FolderEntity?> _resolveFolder(String folderId) async {
    for (final folders in _folderCache.values) {
      for (final folder in folders) {
        if (folder.id == folderId) {
          return folder;
        }
      }
    }
    return null;
  }
}

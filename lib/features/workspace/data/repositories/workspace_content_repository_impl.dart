import 'dart:async';
import 'dart:convert';
import 'package:uuid/uuid.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/repositories/workspace_content_repository.dart';
import '../../domain/entities/folder_entity.dart';
import '../../../document/domain/entities/document_entity.dart';
import '../datasources/workspace_content_local_data_source.dart';
import '../datasources/workspace_content_remote_data_source.dart';
import '../models/local/folder_isar.dart';
import '../../../document/data/models/local/document_isar.dart';
import '../../../main/data/models/local/mutation_queue_isar.dart';
import '../../../../core/utils/logger.dart';

class WorkspaceContentRepositoryImpl implements WorkspaceContentRepository {
  final WorkspaceContentLocalDataSource _localDS;
  final WorkspaceContentRemoteDataSource _remoteDS;
  final Uuid _uuid = const Uuid();

  WorkspaceContentRepositoryImpl(this._localDS, this._remoteDS);

  @override
  Stream<List<FolderEntity>> watchFolders(String workspaceId, {String? parentFolderId}) {
    return _localDS.watchFolders(workspaceId, parentFolderId: parentFolderId).map((isars) {
      return isars.map((i) => FolderEntity(
        id: i.syncId,
        title: i.title,
        workspaceId: i.workspaceId,
        parentFolderId: i.parentFolderId,
        iconName: i.iconName,
        colorHex: i.colorHex,
        createdAt: i.createdAt,
        isSynced: i.isSynced,
      )).toList();
    });
  }

  @override
  Stream<List<DocumentEntity>> watchDocuments(String workspaceId, {String? folderId}) {
    return _localDS.watchDocuments(workspaceId, folderId: folderId).map((isars) {
      return isars.map((i) => DocumentEntity(
        id: i.syncId,
        title: i.title,
        workspaceId: i.workspaceId,
        folderId: i.folderId,
        authorId: i.authorId,
        status: i.status,
        metadata: i.metadata,
        content: i.content,
        createdAt: i.createdAt,
        isSynced: i.isSynced,
      )).toList();
    });
  }

  @override
  Future<void> syncFoldersFromServer(String workspaceId) async {
    try {
      final remotes = await _remoteDS.getFolders(workspaceId);
      final list = remotes.map((m) => FolderIsar()
        ..syncId = m.id
        ..workspaceId = m.workspaceId
        ..parentFolderId = m.parentFolderId
        ..title = m.title
        ..iconName = m.iconName
        ..colorHex = m.colorHex
        ..createdAt = m.createdAt
        ..updatedAt = DateTime.now()
        ..isSynced = true).toList();
      await _localDS.saveFolders(list);
    } catch (e) {
      log.e('Ошибка синхронизации папок: $e');
    }
  }

  @override
  Future<void> syncDocumentsFromServer(String workspaceId) async {
    try {
      final locals = await _localDS.getAllDocuments(workspaceId);
      
      // Сначала пытаемся выгрузить локальные диффы, если они есть
      for (final doc in locals) {
        if (doc.unpushedDeltas.isNotEmpty) {
           await _trySyncDeltas(doc);
        }
      }

      // Затем стягиваем обновления с сервера
      final remotes = await _remoteDS.getDocuments(workspaceId);
      final list = <DocumentIsar>[];
      
      for (final m in remotes) {
        final existingLocal = locals.where((l) => l.syncId == m.id).firstOrNull;
        
        // Если после всех попыток отправки остались непропушенные дельты 
        // (например, нет сети), мы НЕ затираем локальный файл!
        if (existingLocal != null && existingLocal.unpushedDeltas.isNotEmpty) {
           continue; 
        }
        
        final doc = DocumentIsar()
          ..syncId = m.id
          ..workspaceId = m.workspaceId
          ..folderId = m.folderId
          ..title = m.title
          ..authorId = m.authorId
          ..status = m.status
          ..metadata = m.metadata
          ..content = m.content
          ..createdAt = m.createdAt
          ..updatedAt = DateTime.now()
          ..isSynced = true;
          
        list.add(doc);
      }
      
      await _localDS.saveDocuments(list);
    } catch (e) {
      log.e('Ошибка синхронизации документов: $e');
    }
  }

  @override
  Future<void> createFolder({
    required String title,
    required String workspaceId,
    String? parentFolderId,
  }) async {
    final newId = _uuid.v4();
    final now = DateTime.now();

    final localDoc = FolderIsar()
      ..syncId = newId
      ..workspaceId = workspaceId
      ..parentFolderId = parentFolderId
      ..title = title
      ..createdAt = now
      ..updatedAt = now
      ..isSynced = false;

    await _localDS.saveFolder(localDoc);

    try {
      final payload = {
        'id': newId,
        'title': title,
        'workspace_id': workspaceId,
        'parent_folder_id': parentFolderId,
      };
      await _remoteDS.createFolder(payload);
      
      localDoc.isSynced = true;
      await _localDS.saveFolder(localDoc);
      log.i('✅ Папка сохранена на сервере');
    } catch (e) {
      log.w('Не удалось отправить папку: $e');
    }
  }

  @override
  Future<void> createDocument({
    required String title,
    required String workspaceId,
    String? folderId,
    String? content,
  }) async {
    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null) throw Exception('Пользователь не авторизован');

    final newId = _uuid.v4();
    final now = DateTime.now();

    final localDoc = DocumentIsar()
      ..syncId = newId
      ..workspaceId = workspaceId
      ..folderId = folderId
      ..title = title
      ..authorId = userId
      ..status = 'draft'
      ..metadata = '{}'
      ..content = content ?? '[{"insert":"\\n"}]'
      ..createdAt = now
      ..updatedAt = now
      ..isSynced = false;

    await _localDS.saveDocument(localDoc);

    try {
      final payload = {
        'id': newId,
        'title': title,
        'workspace_id': workspaceId,
        'folder_id': folderId,
        'author_id': userId,
        'status': 'draft',
      };
      await _remoteDS.createDocument(payload);
      
      localDoc.isSynced = true;
      await _localDS.saveDocument(localDoc);
      log.i('✅ Документ сохранен на сервере');
    } catch (e) {
      log.w('Не удалось отправить документ: $e');
    }
  }

  @override
  Future<DocumentEntity?> getDocumentById(String documentId) async {
    final localDoc = await _localDS.getDocumentById(documentId);
    if (localDoc == null) return null;
    
    return DocumentEntity(
      id: localDoc.syncId,
      title: localDoc.title,
      workspaceId: localDoc.workspaceId,
      folderId: localDoc.folderId,
      authorId: localDoc.authorId,
      status: localDoc.status,
      metadata: localDoc.metadata,
      content: localDoc.content,
      createdAt: localDoc.createdAt,
      isSynced: localDoc.isSynced,
    );
  }

  @override
  Future<void> updateDocument(DocumentEntity document) async {
    final localDoc = await _localDS.getDocumentById(document.id);
    if (localDoc == null) return;

    localDoc.title = document.title;
    localDoc.content = document.content;
    localDoc.updatedAt = DateTime.now();
    localDoc.isSynced = false;

    await _localDS.saveDocument(localDoc);

    try {
      final payload = {
        'title': document.title,
        'content': jsonDecode(document.content),
        'updated_at': DateTime.now().toIso8601String(),
      };
      await _remoteDS.updateDocument(document.id, payload);
      
      localDoc.isSynced = true;
      await _localDS.saveDocument(localDoc);
      log.i('✅ Синхронизация изменений документа завершена');
    } catch (e) {
      log.w('Не удалось синхронизировать сохранение: $e');
    }
  }

  @override
  Future<void> updateFolderStatus(String folderId, String status) async {
    // Временно получаем папку напрямую из Isar и сохраняем 
    // (в идеале добавить getFolderById в LocalDS)
    try {
      await _remoteDS.updateFolder(folderId, {'status': status});
    } catch (e) {
      log.w('Ошибка синхронизации: $e');
    }
  }

  @override
  Future<void> deleteFolder(String folderId) async {
    await _localDS.deleteFolder(folderId);
    try {
      await _remoteDS.deleteFolder(folderId);
    } catch (e) {
      log.w('Ошибка удаления папки на сервере, отправляем в очередь: $e');
      final mutation = MutationQueueIsar()
        ..createdAt = DateTime.now()
        ..operationType = 'delete'
        ..tableName = 'folders'
        ..syncId = folderId
        ..payload = '{}'
        ..status = 'pending';
      await _localDS.saveMutation(mutation);
    }
  }

  @override
  Future<void> updateDocumentStatus(String documentId, String status) async {
    final localDoc = await _localDS.getDocumentById(documentId);
    if (localDoc == null) return;
    localDoc.status = status;
    localDoc.isSynced = false;
    await _localDS.saveDocument(localDoc);

    try {
      await _remoteDS.updateDocument(documentId, {'status': status});
      localDoc.isSynced = true;
      await _localDS.saveDocument(localDoc);
    } catch (e) {
      log.w('Ошибка синхронизации: $e');
    }
  }

  @override
  Future<void> deleteDocument(String documentId) async {
    await _localDS.deleteDocument(documentId);
    try {
      await _remoteDS.deleteDocument(documentId);
    } catch (e) {
      log.w('Ошибка удаления документа на сервере, отправляем в очередь: $e');
      final mutation = MutationQueueIsar()
        ..createdAt = DateTime.now()
        ..operationType = 'delete'
        ..tableName = 'documents'
        ..syncId = documentId
        ..payload = '{}'
        ..status = 'pending';
      await _localDS.saveMutation(mutation);
    }
  }

  // --- Буфер дельт в памяти (без I/O на каждый символ!) ---
  final Map<String, List<String>> _pendingDeltaBuffers = {};
  final Map<String, Timer> _syncTimers = {};

  @override
  void updateDocumentContentDelta(String documentId, String diffDeltaJson) {
    // Просто кладём дельту в память — мгновенно, без Isar, без фриза
    _pendingDeltaBuffers.putIfAbsent(documentId, () => []);
    _pendingDeltaBuffers[documentId]!.add(diffDeltaJson);
    
    log.i('🟡 [Repo] Дельта добавлена в буфер (${_pendingDeltaBuffers[documentId]!.length} в очереди), таймер на 2 сек...');
    
    // Сбрасываем таймер: через 2 сек тишины — flush в Isar + sync
    _syncTimers[documentId]?.cancel();
    _syncTimers[documentId] = Timer(const Duration(seconds: 2), () {
      log.i('⏰ [Repo] Таймер сработал! Запускаем _flushAndSync...');
      _flushAndSync(documentId);
    });
  }

  Future<void> _flushAndSync(String documentId) async {
    final buffered = _pendingDeltaBuffers.remove(documentId);
    if (buffered == null || buffered.isEmpty) return;

    var localDoc = await _localDS.getDocumentById(documentId);
    
    if (localDoc == null) {
      log.w('Документ $documentId не найден в Isar, пробуем скачать с сервера...');
      try {
        final remoteDoc = await _remoteDS.getDocumentById(documentId);
        if (remoteDoc != null) {
          final newLocal = DocumentIsar()
            ..syncId = remoteDoc.id
            ..workspaceId = remoteDoc.workspaceId
            ..folderId = remoteDoc.folderId
            ..title = remoteDoc.title
            ..authorId = remoteDoc.authorId
            ..status = remoteDoc.status
            ..metadata = remoteDoc.metadata
            ..content = remoteDoc.content
            ..createdAt = remoteDoc.createdAt
            ..updatedAt = DateTime.now()
            ..isSynced = true;
          await _localDS.saveDocument(newLocal);
          localDoc = newLocal;
          log.i('✅ Документ $documentId скачан и сохранён в Isar');
        }
      } catch (e) {
        log.e('Не удалось скачать документ с сервера: $e');
      }
    }

    if (localDoc == null) {
      log.e('⛔ Документ $documentId не найден. ${buffered.length} дельт потеряно.');
      return;
    }

    // Одна запись Isar на всю пачку дельт
    final deltas = localDoc.unpushedDeltas.toList();
    deltas.addAll(buffered);
    localDoc.unpushedDeltas = deltas;
    localDoc.isSynced = false;
    await _localDS.saveDocument(localDoc);

    log.i('📦 Сброшено ${buffered.length} дельт в Isar, синхронизируем...');
    await _trySyncDeltas(localDoc);
  }

  Future<void> _trySyncDeltas(DocumentIsar doc) async {
    if (doc.unpushedDeltas.isEmpty) return;
    
    try {
       final session = Supabase.instance.client.auth.currentSession;
       if (session != null && session.isExpired) {
          try {
             await Supabase.instance.client.auth.refreshSession();
          } catch (e) {
             log.w('Не удалось обновить токен: $e');
          }
       }

       // Собираем ВСЕ дельты в один массив и отправляем ОДНИМ запросом
       final allDeltaOps = doc.unpushedDeltas
           .map((s) => jsonDecode(s))
           .toList();

       log.i('📤 Отправляем ${allDeltaOps.length} дельт одним пакетом для ${doc.syncId}...');
       
       final res = await Supabase.instance.client.functions.invoke(
         'sync_document',
         body: {
            'document_id': doc.syncId,
            'diff_deltas': allDeltaOps,
         }
       );
       
       if (res.status == 200) {
         log.i('✅ Все дельты успешно доставлены на сервер!');
         final data = res.data;
         final finalContent = data['final_content'];
         final local = await _localDS.getDocumentById(doc.syncId);
         if (local != null) {
            local.content = jsonEncode(finalContent);
            local.unpushedDeltas = [];
            local.isSynced = true;
            await _localDS.saveDocument(local);
         }
       } else {
         log.e('⚠️ Ошибка от Edge функции: ${res.status} - ${res.data}');
       }
    } catch (e) {
      log.w('Ошибка синхронизации диффов: $e');
    }
  }
}


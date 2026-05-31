import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:isar/isar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../features/document/data/models/local/document_isar.dart';
import '../../features/main/data/models/local/mutation_queue_isar.dart';
import '../../features/main/data/models/local/workspace_isar.dart';
import '../../features/workspace/data/models/local/folder_isar.dart';
import '../utils/local_storage.dart';
import '../utils/logger.dart';

class SyncService {
  final Connectivity _connectivity;
  final SupabaseClient _supabase;
  final IsarDatabase _db;

  StreamSubscription? _subscription;
  bool _isProcessing = false;

  SyncService(this._connectivity, this._supabase, this._db);

  void init() {
    log.i('🔄 Запуск фонового демона синхронизации (Sync Service)...');
    _subscription = _connectivity.onConnectivityChanged.listen((
      ConnectivityResult result,
    ) {
      if (result == ConnectivityResult.none) return;
      log.i('🌐 Подключение к сети найдено. Запуск фоновой синхронизации!');
      _processPendingSyncs();
    });

    _connectivity.checkConnectivity().then((result) {
      if (result != ConnectivityResult.none) {
        _processPendingSyncs();
      }
    });
  }

  void dispose() {
    _subscription?.cancel();
  }

  Future<void> _processPendingSyncs() async {
    if (_isProcessing) return;
    _isProcessing = true;

    try {
      final isar = _db.isar;

      final pendingWorkspaces = await isar.workspaceIsars
          .filter()
          .isSyncedEqualTo(false)
          .findAll();
      for (final ws in pendingWorkspaces) {
        try {
          final payload = {
            'id': ws.syncId,
            'title': ws.title,
            'description': ws.description,
            'owner_id': ws.ownerId,
            'status': ws.status,
            'updated_at': ws.updatedAt.toIso8601String(),
          };
          await _supabase.from('workspaces').upsert(payload);
          ws.isSynced = true;
          await isar.writeTxn(() async => isar.workspaceIsars.putBySyncId(ws));
          log.i('☁️ Workspace "${ws.title}" успешно синхронизирован!');
        } catch (e) {
          log.w('Ошибка синхронизации Workspace ${ws.syncId}: $e');
        }
      }

      final pendingFolders = await isar.folderIsars
          .filter()
          .isSyncedEqualTo(false)
          .findAll();
      for (final fol in pendingFolders) {
        try {
          final payload = {
            'id': fol.syncId,
            'workspace_id': fol.workspaceId,
            'parent_folder_id': fol.parentFolderId,
            'title': fol.title,
            'icon_name': fol.iconName,
            'color_hex': fol.colorHex,
          };
          await _supabase.from('folders').upsert(payload);
          fol.isSynced = true;
          await isar.writeTxn(() async => isar.folderIsars.putByIndex('syncId', fol));
          log.i('☁️ Папка "${fol.title}" успешно синхронизирована!');
        } catch (e) {
          log.w('Ошибка синхронизации Папки ${fol.syncId}: $e');
        }
      }

      final pendingDocs = await isar.documentIsars
          .filter()
          .isSyncedEqualTo(false)
          .findAll();
      for (final doc in pendingDocs) {
        try {
          final payload = {
            'id': doc.syncId,
            'workspace_id': doc.workspaceId,
            'folder_id': doc.folderId,
            'author_id': doc.authorId,
            'title': doc.title,
            'status': doc.status,
            'content': jsonDecode(doc.content),
            'updated_at': doc.updatedAt.toIso8601String(),
          };
          await _supabase.from('documents').upsert(payload);
          doc.isSynced = true;
          await isar.writeTxn(() async => isar.documentIsars.putByIndex('syncId', doc));
          log.i('☁️ Документ "${doc.title}" успешно синхронизирован!');
        } catch (e) {
          log.w('Ошибка синхронизации Документа ${doc.syncId}: $e');
        }
      }

      final pendingMutations = await isar.mutationQueueIsars
          .filter()
          .statusEqualTo('pending')
          .findAll();
      for (final m in pendingMutations) {
        try {
          if (m.operationType == 'delete') {
            await _supabase.from(m.tableName).delete().eq('id', m.syncId);
          }
          await isar.writeTxn(() async => isar.mutationQueueIsars.delete(m.id));
          log.i('🗑️ Операция удаления [${m.tableName}] синхронизирована!');
        } catch (e) {
          log.w('Ошибка синхронизации удаления [${m.tableName}]: $e');
          m.retryCount += 1;
          if (m.retryCount > 10) m.status = 'failed';
          await isar.writeTxn(() async => isar.mutationQueueIsars.put(m));
        }
      }
    } catch (e) {
      log.e('Общая ошибка в демоне синхронизации: $e');
    } finally {
      _isProcessing = false;
    }
  }
}

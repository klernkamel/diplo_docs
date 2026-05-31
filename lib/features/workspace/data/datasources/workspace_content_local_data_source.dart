import 'package:isar/isar.dart';
import '../../../../core/utils/local_storage.dart';
import '../models/local/folder_isar.dart';
import '../../../document/data/models/local/document_isar.dart';
import '../../../main/data/models/local/mutation_queue_isar.dart';

class WorkspaceContentLocalDataSource {
  final IsarDatabase _db;

  WorkspaceContentLocalDataSource(this._db);

  Stream<List<FolderIsar>> watchFolders(String workspaceId, {String? parentFolderId}) {
    var query = _db.isar.folderIsars.filter().workspaceIdEqualTo(workspaceId);
    
    if (parentFolderId != null) {
      query = query.parentFolderIdEqualTo(parentFolderId);
    } else {
      query = query.parentFolderIdIsNull();
    }
    
    return query.sortByCreatedAt().watch(fireImmediately: true);
  }

  Stream<List<DocumentIsar>> watchDocuments(String workspaceId, {String? folderId}) {
    var query = _db.isar.documentIsars.filter().workspaceIdEqualTo(workspaceId);
    
    if (folderId != null) {
      query = query.folderIdEqualTo(folderId);
    } else {
      query = query.folderIdIsNull();
    }
    
    return query.sortByCreatedAt().watch(fireImmediately: true);
  }

  Future<DocumentIsar?> getDocumentById(String syncId) async {
    return await _db.isar.documentIsars.filter().syncIdEqualTo(syncId).findFirst();
  }

  Future<List<DocumentIsar>> getAllDocuments(String workspaceId) async {
    return await _db.isar.documentIsars.filter().workspaceIdEqualTo(workspaceId).findAll();
  }

  Future<void> saveFolder(FolderIsar folder) async {
    await _db.isar.writeTxn(() async {
      await _db.isar.folderIsars.putByIndex('syncId', folder);
    });
  }

  Future<void> saveFolders(List<FolderIsar> folders) async {
    await _db.isar.writeTxn(() async {
      for (var folder in folders) {
        await _db.isar.folderIsars.putByIndex('syncId', folder);
      }
    });
  }

  Future<void> saveDocument(DocumentIsar doc) async {
    await _db.isar.writeTxn(() async {
      await _db.isar.documentIsars.putByIndex('syncId', doc);
    });
  }

  Future<void> saveDocuments(List<DocumentIsar> docs) async {
    await _db.isar.writeTxn(() async {
      for (var doc in docs) {
        await _db.isar.documentIsars.putByIndex('syncId', doc);
      }
    });
  }

  Future<void> deleteFolder(String syncId) async {
    await _db.isar.writeTxn(() async {
      await _db.isar.folderIsars.filter().syncIdEqualTo(syncId).deleteAll();
      await _db.isar.folderIsars.filter().parentFolderIdEqualTo(syncId).deleteAll();
      await _db.isar.documentIsars.filter().folderIdEqualTo(syncId).deleteAll();
    });
  }

  Future<void> deleteDocument(String syncId) async {
    await _db.isar.writeTxn(() async {
      await _db.isar.documentIsars.filter().syncIdEqualTo(syncId).deleteAll();
    });
  }

  Future<void> saveMutation(dynamic mutation) async {
    await _db.isar.writeTxn(() async {
      await _db.isar.mutationQueueIsars.put(mutation);
    });
  }
}

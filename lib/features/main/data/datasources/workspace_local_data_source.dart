import 'package:isar/isar.dart';
import '../../../../core/utils/local_storage.dart';
import '../models/local/workspace_isar.dart';
import '../../../workspace/data/models/local/folder_isar.dart';
import '../../../document/data/models/local/document_isar.dart';
import '../models/local/mutation_queue_isar.dart';

class WorkspaceLocalDataSource {
  final IsarDatabase _db;

  WorkspaceLocalDataSource(this._db);

  Stream<List<WorkspaceIsar>> watchWorkspaces() {
    return _db.isar.workspaceIsars.where().watch(fireImmediately: true);
  }

  Future<void> saveWorkspace(WorkspaceIsar workspace) async {
    await _db.isar.writeTxn(() async {
      await _db.isar.workspaceIsars.putBySyncId(workspace);
    });
  }

  Future<void> saveWorkspaces(List<WorkspaceIsar> workspaces) async {
    await _db.isar.writeTxn(() async {
      for (final w in workspaces) {
        await _db.isar.workspaceIsars.putBySyncId(w);
      }
    });
  }

  Future<WorkspaceIsar?> getWorkspaceBySyncId(String syncId) async {
    return _db.isar.workspaceIsars.getBySyncId(syncId);
  }

  Future<void> deleteWorkspace(String syncId) async {
    await _db.isar.writeTxn(() async {
      await _db.isar.workspaceIsars.filter().syncIdEqualTo(syncId).deleteAll();
      await _db.isar.folderIsars.filter().workspaceIdEqualTo(syncId).deleteAll();
      await _db.isar.documentIsars.filter().workspaceIdEqualTo(syncId).deleteAll();
    });
  }

  Future<void> saveMutation(MutationQueueIsar mutation) async {
    await _db.isar.writeTxn(() async {
      await _db.isar.mutationQueueIsars.put(mutation);
    });
  }
}

import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/document/data/models/local/document_isar.dart';
import '../../features/main/data/models/local/mutation_queue_isar.dart';
import '../../features/main/data/models/local/workspace_isar.dart';
import '../../features/workspace/data/models/local/folder_isar.dart';
import 'logger.dart';

class IsarDatabase {
  late final Isar isar;

  Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    isar = await Isar.open(
      [
        WorkspaceIsarSchema,
        FolderIsarSchema,
        DocumentIsarSchema,
        MutationQueueIsarSchema,
      ],
      name: 'diplo_db_v2', // Принудительно используем новое имя БД, обходя кэш Android Auto Backup
      directory: dir.path,
    );
    log.i('✅ Isar BD успешно инициализирована в ${dir.path}');
  }

  Future<void> clearAll() async {
    await isar.writeTxn(() async {
      await isar.clear();
    });
    log.i('🧹 Локальная база данных Isar была полностью очищена!');
  }
}

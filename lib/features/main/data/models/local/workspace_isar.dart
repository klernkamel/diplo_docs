import 'package:isar/isar.dart';

part 'workspace_isar.g.dart';

@collection
class WorkspaceIsar {
  Id id = Isar.autoIncrement;

  /// UUID в Supabase
  @Index(unique: true, replace: true)
  late String syncId;

  late DateTime createdAt;
  late DateTime updatedAt;

  late String title;
  String? description;
  late String ownerId;
  
  String status = 'active';

  /// Флаг синхронизации: true если данные есть на сервере
  bool isSynced = true;
}

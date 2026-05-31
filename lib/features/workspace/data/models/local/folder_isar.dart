import 'package:isar/isar.dart';

part 'folder_isar.g.dart';

@collection
class FolderIsar {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String syncId;

  late DateTime createdAt;
  late DateTime updatedAt;

  late String title;
  
  @Index()
  late String workspaceId;

  @Index()
  String? parentFolderId;

  String? iconName;
  String? colorHex;
  
  String status = 'active';

  bool isSynced = true;
}

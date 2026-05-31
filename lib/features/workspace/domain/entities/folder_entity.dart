import '../../../../core/utils/app_status.dart';

class FolderEntity {
  final String id;
  final String title;
  final String workspaceId;
  final String? parentFolderId;
  final String? iconName;
  final String? colorHex;
  final String status;
  final DateTime createdAt;
  final bool isSynced;

  const FolderEntity({
    required this.id,
    required this.title,
    required this.workspaceId,
    this.parentFolderId,
    this.iconName,
    this.colorHex,
    this.status = AppStatus.active,
    required this.createdAt,
    required this.isSynced,
  });
}

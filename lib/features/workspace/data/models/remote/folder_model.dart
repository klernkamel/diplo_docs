import '../../../../../core/utils/app_status.dart';

class FolderModel {
  final String id;
  final String workspaceId;
  final String? parentFolderId;
  final String title;
  final String? iconName;
  final String? colorHex;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  FolderModel({
    required this.id,
    required this.workspaceId,
    this.parentFolderId,
    required this.title,
    this.iconName,
    this.colorHex,
    this.status = AppStatus.active,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FolderModel.fromJson(Map<String, dynamic> json) {
    return FolderModel(
      id: json['id'] as String,
      workspaceId: json['workspace_id'] as String,
      parentFolderId: json['parent_folder_id'] as String?,
      title: json['title'] as String,
      iconName: json['icon_name'] as String?,
      colorHex: json['color_hex'] as String?,
      status: json['status'] as String? ?? AppStatus.active,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }
}

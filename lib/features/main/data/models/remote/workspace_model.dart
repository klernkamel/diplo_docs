import '../../../domain/entities/workspace_entity.dart';
import '../../../../../core/utils/app_status.dart';

class WorkspaceModel {
  final String id;
  final String title;
  final String? description;
  final String ownerId;
  final String status;
  final DateTime createdAt;

  WorkspaceModel({
    required this.id,
    required this.title,
    this.description,
    required this.ownerId,
    this.status = AppStatus.active,
    required this.createdAt,
  });

  factory WorkspaceModel.fromJson(Map<String, dynamic> json) {
    return WorkspaceModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      ownerId: json['owner_id'] as String,
      status: json['status'] as String? ?? AppStatus.active,
      createdAt: DateTime.parse(json['created_at'] as String).toLocal(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'owner_id': ownerId,
      'status': status,
      'created_at': createdAt.toUtc().toIso8601String(),
    };
  }

  WorkspaceEntity toEntity() {
    return WorkspaceEntity(
      id: id,
      title: title,
      description: description,
      ownerId: ownerId,
      status: status,
      createdAt: createdAt,
      isSynced: true,
    );
  }
}

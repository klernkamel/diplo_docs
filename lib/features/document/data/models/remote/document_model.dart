import 'dart:convert';

class DocumentModel {
  final String id;
  final String workspaceId;
  final String? folderId;
  final String authorId;
  final String title;
  final String status;
  final String metadata;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;

  DocumentModel({
    required this.id,
    required this.workspaceId,
    this.folderId,
    required this.authorId,
    required this.title,
    required this.status,
    required this.metadata,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DocumentModel.fromJson(Map<String, dynamic> json) {
    return DocumentModel(
      id: json['id'] as String,
      workspaceId: json['workspace_id'] as String,
      folderId: json['folder_id'] as String?,
      authorId: json['author_id'] as String,
      title: json['title'] as String,
      status: json['status'] as String? ?? 'draft',
      metadata: json['metadata'] != null ? jsonEncode(json['metadata']) : '{}',
      content: json['content'] != null ? jsonEncode(json['content']) : '[{"insert":"\\n"}]',
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }
}

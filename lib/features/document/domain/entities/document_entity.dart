class DocumentEntity {
  final String id;
  final String title;
  final String workspaceId;
  final String? folderId;
  final String authorId;
  final String status;
  final String metadata;
  final String content;
  final DateTime createdAt;
  final bool isSynced;

  const DocumentEntity({
    required this.id,
    required this.title,
    required this.workspaceId,
    this.folderId,
    required this.authorId,
    required this.status,
    required this.metadata,
    required this.content,
    required this.createdAt,
    required this.isSynced,
  });
}

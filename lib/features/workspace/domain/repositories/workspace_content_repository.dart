import '../entities/folder_entity.dart';
import '../../../document/domain/entities/document_entity.dart';

abstract class WorkspaceContentRepository {
  /// Подписка на локальные папки в реальном времени (Offline-First)
  Stream<List<FolderEntity>> watchFolders(String workspaceId, {String? parentFolderId});

  /// Подписка на локальные документы в реальном времени (Offline-First)
  Stream<List<DocumentEntity>> watchDocuments(String workspaceId, {String? folderId});

  /// Фоновая синхронизация папок с сервером
  Future<void> syncFoldersFromServer(String workspaceId);

  /// Фоновая синхронизация документов с сервером
  Future<void> syncDocumentsFromServer(String workspaceId);

  /// Создание новой папки (Сохраняется локально, затем летит на сервер)
  Future<void> createFolder({
    required String title,
    required String workspaceId,
    String? parentFolderId,
  });

  Future<void> createDocument({
    required String title,
    required String workspaceId,
    String? folderId,
    String? content,
  });

  /// Получает документ по ID
  Future<DocumentEntity?> getDocumentById(String documentId);

  /// Обновляет существующий документ (целиком)
  Future<void> updateDocument(DocumentEntity document);
  
  /// Отправляет микро-патч изменений (Pseudo-CRDT)
  void updateDocumentContentDelta(String documentId, String diffDeltaJson);

  Future<void> updateFolderStatus(String folderId, String status);
  Future<void> deleteFolder(String folderId);

  Future<void> updateDocumentStatus(String documentId, String status);
  Future<void> deleteDocument(String documentId);
}

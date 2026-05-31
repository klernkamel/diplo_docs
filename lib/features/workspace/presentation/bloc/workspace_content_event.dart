import 'package:freezed_annotation/freezed_annotation.dart';

part 'workspace_content_event.freezed.dart';

@freezed
class WorkspaceContentEvent with _$WorkspaceContentEvent {
  const factory WorkspaceContentEvent.init({String? parentFolderId}) = InitContentEvent;
  const factory WorkspaceContentEvent.createFolder(String title, {String? parentFolderId, required void Function() onComplete}) = CreateFolderEvent;
  const factory WorkspaceContentEvent.createDocument(String title, {String? folderId, String? content, required void Function() onComplete}) = CreateDocumentEvent;
  
  const factory WorkspaceContentEvent.deleteFolder(String folderId) = DeleteFolderEvent;
  const factory WorkspaceContentEvent.updateFolderStatus(String folderId, String status) = UpdateFolderStatusEvent;
  
  const factory WorkspaceContentEvent.deleteDocument(String documentId) = DeleteDocumentEvent;
  const factory WorkspaceContentEvent.updateDocumentStatus(String documentId, String status) = UpdateDocumentStatusEvent;
}

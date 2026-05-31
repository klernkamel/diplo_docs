import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/workspace_content_repository.dart';
import 'workspace_content_event.dart';
import 'workspace_content_state.dart';
import '../../../../core/utils/api_result.dart';

class WorkspaceContentBloc
    extends Bloc<WorkspaceContentEvent, WorkspaceContentState> {
  final WorkspaceContentRepository _repository;
  final String workspaceId;

  WorkspaceContentBloc(this._repository, this.workspaceId)
    : super(const WorkspaceContentState()) {
    on<InitContentEvent>(_onInit);
    on<CreateFolderEvent>(_onCreateFolder);
    on<CreateDocumentEvent>(_onCreateDocument);
    on<DeleteFolderEvent>(_onDeleteFolder);
    on<UpdateFolderStatusEvent>(_onUpdateFolderStatus);
    on<DeleteDocumentEvent>(_onDeleteDocument);
    on<UpdateDocumentStatusEvent>(_onUpdateDocumentStatus);
  }

  Future<void> _onInit(
    InitContentEvent event,
    Emitter<WorkspaceContentState> emit,
  ) async {
    emit(
      state.copyWith(
        foldersResult: const ApiResult.loading(),
        documentsResult: const ApiResult.loading(),
      ),
    );

    // Параллельно запускаем синхронизацию
    _repository.syncFoldersFromServer(workspaceId);
    _repository.syncDocumentsFromServer(workspaceId);

    // Подписываемся на локальные папки
    final foldersStream = _repository.watchFolders(
      workspaceId,
      parentFolderId: event.parentFolderId,
    );
    final docsStream = _repository.watchDocuments(
      workspaceId,
      folderId: event.parentFolderId,
    );

    await Future.wait([
      emit.forEach(
        foldersStream,
        onData: (folders) =>
            state.copyWith(foldersResult: ApiResult.data(folders)),
        onError: (err, _) =>
            state.copyWith(foldersResult: ApiResult.error(err.toString())),
      ),
      emit.forEach(
        docsStream,
        onData: (docs) => state.copyWith(documentsResult: ApiResult.data(docs)),
        onError: (err, _) =>
            state.copyWith(documentsResult: ApiResult.error(err.toString())),
      ),
    ]);
  }

  Future<void> _onCreateFolder(
    CreateFolderEvent event,
    Emitter<WorkspaceContentState> emit,
  ) async {
    emit(state.copyWith(actionResult: const ApiResult.loading()));
    try {
      await _repository.createFolder(
        title: event.title,
        workspaceId: workspaceId,
        parentFolderId: event.parentFolderId,
      );
      emit(state.copyWith(actionResult: const ApiResult.data(null)));
      event.onComplete();
    } catch (e) {
      emit(state.copyWith(actionResult: ApiResult.error(e.toString())));
    }
  }

  Future<void> _onCreateDocument(
    CreateDocumentEvent event,
    Emitter<WorkspaceContentState> emit,
  ) async {
    emit(state.copyWith(actionResult: const ApiResult.loading()));
    try {
      await _repository.createDocument(
        title: event.title,
        workspaceId: workspaceId,
        folderId: event.folderId,
        content: event.content,
      );
      emit(state.copyWith(actionResult: const ApiResult.data(null)));
      event.onComplete();
    } catch (e) {
      emit(state.copyWith(actionResult: ApiResult.error(e.toString())));
    }
  }

  Future<void> _onDeleteFolder(
    DeleteFolderEvent event,
    Emitter<WorkspaceContentState> emit,
  ) async {
    try {
      await _repository.deleteFolder(event.folderId);
    } catch (e) {
      // Игнорируем в UI пока
    }
  }

  Future<void> _onUpdateFolderStatus(
    UpdateFolderStatusEvent event,
    Emitter<WorkspaceContentState> emit,
  ) async {
    try {
      await _repository.updateFolderStatus(event.folderId, event.status);
    } catch (e) {
    }
  }

  Future<void> _onDeleteDocument(
    DeleteDocumentEvent event,
    Emitter<WorkspaceContentState> emit,
  ) async {
    try {
      await _repository.deleteDocument(event.documentId);
    } catch (e) {
    }
  }

  Future<void> _onUpdateDocumentStatus(
    UpdateDocumentStatusEvent event,
    Emitter<WorkspaceContentState> emit,
  ) async {
    try {
      await _repository.updateDocumentStatus(event.documentId, event.status);
    } catch (e) {
    }
  }
}

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';
import '../../../workspace/domain/repositories/workspace_content_repository.dart';
import '../../../../core/utils/api_result.dart';
import 'document_editor_event.dart';
import 'document_editor_state.dart';
import '../../domain/entities/document_entity.dart';

class DocumentEditorBloc
    extends Bloc<DocumentEditorEvent, DocumentEditorState> {
  final WorkspaceContentRepository _repository;
  final String _documentId;

  DocumentEditorBloc(this._repository, this._documentId)
    : super(const DocumentEditorState()) {
    on<LoadDocumentEvent>(_onLoadDocument);

    // Каждая дельта уникальна и не может быть пропущена — без debounce!
    // Дельты копятся в unpushedDeltas в репозитории и отправляются по одной.
    on<ContentChangedEvent>(_onContentChanged);
    on<TitleChangedEvent>(
      _onTitleChanged,
      transformer: (events, mapper) =>
          events.debounceTime(const Duration(seconds: 2)).asyncExpand(mapper),
    );
  }

  Future<void> _onLoadDocument(
    LoadDocumentEvent event,
    Emitter<DocumentEditorState> emit,
  ) async {
    emit(state.copyWith(documentResult: const ApiResult.loading()));
    try {
      final doc = await _repository.getDocumentById(_documentId);
      if (doc != null) {
        emit(state.copyWith(documentResult: ApiResult.data(doc)));
      } else {
        emit(
          state.copyWith(
            documentResult: const ApiResult.error('Документ не найден'),
          ),
        );
      }
    } catch (e) {
      emit(state.copyWith(documentResult: ApiResult.error(e.toString())));
    }
  }

  void _onContentChanged(
    ContentChangedEvent event,
    Emitter<DocumentEditorState> emit,
  ) {
    final currentDoc = state.documentResult.whenOrNull(data: (d) => d);
    if (currentDoc == null) return;

    // Просто кладём дельту в буфер — мгновенно, без перестроения UI
    debugPrint('🟢 [Bloc] _onContentChanged called, forwarding to repository...');
    _repository.updateDocumentContentDelta(_documentId, event.deltaJson);
  }

  Future<void> _onTitleChanged(
    TitleChangedEvent event,
    Emitter<DocumentEditorState> emit,
  ) async {
    final currentDoc = state.documentResult.whenOrNull(data: (d) => d);
    if (currentDoc == null) return;

    emit(state.copyWith(isSaving: true));

    final updatedDoc = DocumentEntity(
      id: currentDoc.id,
      title: event.title, // Обновляем заголовок
      workspaceId: currentDoc.workspaceId,
      folderId: currentDoc.folderId,
      authorId: currentDoc.authorId,
      status: currentDoc.status,
      metadata: currentDoc.metadata,
      content: currentDoc.content,
      createdAt: currentDoc.createdAt,
      isSynced: false,
    );

    await _repository.updateDocument(updatedDoc);

    emit(
      state.copyWith(
        isSaving: false,
        documentResult: ApiResult.data(updatedDoc),
      ),
    );
  }
}

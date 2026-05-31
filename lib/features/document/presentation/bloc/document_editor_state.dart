import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/document_entity.dart';
import '../../../../core/utils/api_result.dart';

part 'document_editor_state.freezed.dart';

@freezed
class DocumentEditorState with _$DocumentEditorState {
  const factory DocumentEditorState({
    @Default(ApiResult.init()) ApiResult<DocumentEntity> documentResult,
    @Default(false) bool isSaving,
  }) = _DocumentEditorState;
}

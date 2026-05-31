import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/utils/api_result.dart';
import '../../domain/entities/folder_entity.dart';
import '../../../document/domain/entities/document_entity.dart';

part 'workspace_content_state.freezed.dart';

@freezed
class WorkspaceContentState with _$WorkspaceContentState {
  const factory WorkspaceContentState({
    @Default(ApiResult.init()) ApiResult<List<FolderEntity>> foldersResult,
    @Default(ApiResult.init()) ApiResult<List<DocumentEntity>> documentsResult,
    @Default(ApiResult.init()) ApiResult<void> actionResult,
  }) = _WorkspaceContentState;
}

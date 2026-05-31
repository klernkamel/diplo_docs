import 'package:equatable/equatable.dart';
import '../../../../core/utils/api_result.dart';
import '../../domain/entities/workspace_entity.dart';
import '../../domain/entities/user_profile_entity.dart';

class MainState extends Equatable {
  final ApiResult<List<WorkspaceEntity>> workspacesResult;
  final ApiResult<void> actionResult; // Состояние для создания и других мутаций
  final ApiResult<UserProfileEntity> profileResult;
  final int documentsCount;

  const MainState({
    this.workspacesResult = const ApiResult.init(),
    this.actionResult = const ApiResult.init(),
    this.profileResult = const ApiResult.init(),
    this.documentsCount = 0,
  });

  MainState copyWith({
    ApiResult<List<WorkspaceEntity>>? workspacesResult,
    ApiResult<void>? actionResult,
    ApiResult<UserProfileEntity>? profileResult,
    int? documentsCount,
  }) {
    return MainState(
      workspacesResult: workspacesResult ?? this.workspacesResult,
      actionResult: actionResult ?? this.actionResult,
      profileResult: profileResult ?? this.profileResult,
      documentsCount: documentsCount ?? this.documentsCount,
    );
  }

  @override
  List<Object?> get props => [workspacesResult, actionResult, profileResult, documentsCount];
}

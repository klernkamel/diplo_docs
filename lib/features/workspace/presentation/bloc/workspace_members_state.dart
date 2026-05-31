import 'package:equatable/equatable.dart';
import '../../../../core/utils/api_result.dart';
import '../../../main/domain/entities/workspace_member_entity.dart';

class WorkspaceMembersState extends Equatable {
  final ApiResult<List<WorkspaceMemberEntity>> membersResult;
  final ApiResult<void> actionResult; // Result of invite, remove, etc

  const WorkspaceMembersState({
    this.membersResult = const ApiResult.init(),
    this.actionResult = const ApiResult.init(),
  });

  WorkspaceMembersState copyWith({
    ApiResult<List<WorkspaceMemberEntity>>? membersResult,
    ApiResult<void>? actionResult,
  }) {
    return WorkspaceMembersState(
      membersResult: membersResult ?? this.membersResult,
      actionResult: actionResult ?? this.actionResult,
    );
  }

  @override
  List<Object?> get props => [membersResult, actionResult];
}

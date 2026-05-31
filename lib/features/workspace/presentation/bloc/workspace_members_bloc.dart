import 'package:flutter_bloc/flutter_bloc.dart';
import 'workspace_members_event.dart';
import 'workspace_members_state.dart';
import '../../../main/domain/repositories/workspace_repository.dart';
import '../../../../core/utils/api_result.dart';

class WorkspaceMembersBloc extends Bloc<WorkspaceMembersEvent, WorkspaceMembersState> {
  final WorkspaceRepository _repository;
  final String workspaceId;

  WorkspaceMembersBloc(this._repository, this.workspaceId) : super(const WorkspaceMembersState()) {
    on<FetchMembersEvent>(_onFetchMembers);
    on<InviteMemberEvent>(_onInviteMember);
    on<RemoveMemberEvent>(_onRemoveMember);
    on<UpdateMemberRoleEvent>(_onUpdateMemberRole);
  }

  Future<void> _onFetchMembers(FetchMembersEvent event, Emitter<WorkspaceMembersState> emit) async {
    emit(state.copyWith(membersResult: const ApiResult.loading()));
    try {
      final members = await _repository.fetchMembers(workspaceId);
      emit(state.copyWith(membersResult: ApiResult.data(members)));
    } catch (e) {
      emit(state.copyWith(membersResult: ApiResult.error(e.toString())));
    }
  }

  Future<void> _onInviteMember(InviteMemberEvent event, Emitter<WorkspaceMembersState> emit) async {
    emit(state.copyWith(actionResult: const ApiResult.loading()));
    try {
      await _repository.inviteMember(workspaceId, event.email, event.role);
      emit(state.copyWith(actionResult: const ApiResult.data(null)));
      add(FetchMembersEvent()); // Refresh list
    } catch (e) {
      emit(state.copyWith(actionResult: ApiResult.error(e.toString())));
    }
  }

  Future<void> _onRemoveMember(RemoveMemberEvent event, Emitter<WorkspaceMembersState> emit) async {
    emit(state.copyWith(actionResult: const ApiResult.loading()));
    try {
      await _repository.removeMember(workspaceId, event.userId);
      emit(state.copyWith(actionResult: const ApiResult.data(null)));
      add(FetchMembersEvent()); // Refresh
    } catch (e) {
      emit(state.copyWith(actionResult: ApiResult.error(e.toString())));
    }
  }

  Future<void> _onUpdateMemberRole(UpdateMemberRoleEvent event, Emitter<WorkspaceMembersState> emit) async {
    emit(state.copyWith(actionResult: const ApiResult.loading()));
    try {
      await _repository.updateMemberRole(workspaceId, event.userId, event.role);
      emit(state.copyWith(actionResult: const ApiResult.data(null)));
      add(FetchMembersEvent()); // Refresh
    } catch (e) {
      emit(state.copyWith(actionResult: ApiResult.error(e.toString())));
    }
  }
}

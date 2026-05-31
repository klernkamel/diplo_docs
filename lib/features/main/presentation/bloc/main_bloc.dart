import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'main_event.dart';
import 'main_state.dart';
import '../../../../core/utils/api_result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/repositories/workspace_repository.dart';

class MainBloc extends Bloc<MainEvent, MainState> {
  final WorkspaceRepository _repository;
  StreamSubscription? _workspacesSub;
  StreamSubscription? _profileSub;
  StreamSubscription<AuthState>? _authSub;

  MainBloc(this._repository) : super(const MainState()) {
    on<MainInitEvent>(_onInit);
    on<AuthSessionChangedEvent>(_onAuthSessionChanged);
    on<CurrentUserProfileUpdatedEvent>(_onCurrentUserProfileUpdated);
    on<CurrentUserProfileErrorEvent>(_onCurrentUserProfileError);
    on<LoadDashboardMetricsEvent>(_onLoadDashboardMetrics);
    on<DocumentsCountUpdatedEvent>(_onDocumentsCountUpdated);
    on<CreateWorkspaceEvent>(_onCreateWorkspace);
    on<WorkspacesUpdatedEvent>(_onWorkspacesUpdated);
    on<DeleteWorkspaceEvent>(_onDeleteWorkspace);
    on<UpdateWorkspaceStatusEvent>(_onUpdateWorkspaceStatus);

    _authSub = Supabase.instance.client.auth.onAuthStateChange.listen((auth) {
      add(AuthSessionChangedEvent(auth.session != null));
    });
  }

  Future<void> _onInit(MainInitEvent event, Emitter<MainState> emit) async {
    emit(state.copyWith(
      workspacesResult: const ApiResult.loading(),
      profileResult: const ApiResult.loading(),
    ));
    add(LoadDashboardMetricsEvent());
    
    // Подписываемся на локальную базу Isar (watch)
    _workspacesSub?.cancel();
    _workspacesSub = _repository.watchWorkspaces().listen((data) {
      add(WorkspacesUpdatedEvent(data));
    });

    _profileSub?.cancel();
    _profileSub = _repository.watchCurrentUserProfile().listen(
      (profile) {
        add(CurrentUserProfileUpdatedEvent(profile));
      },
      onError: (Object error, StackTrace stackTrace) {
        add(CurrentUserProfileErrorEvent(error.toString()));
      },
    );

    // Делаем фоновый опрос сервера чтобы синхронизировать данные
    try {
      await _repository.syncWorkspacesFromServer();
    } catch (e) {
      log.w('Не удалось синхронизировать Workspaces с сервером при старте: $e');
      // Это не мешает потоку из Isar
    }
  }

  Future<void> _onAuthSessionChanged(
    AuthSessionChangedEvent event,
    Emitter<MainState> emit,
  ) async {
    if (!event.hasSession) {
      await _workspacesSub?.cancel();
      await _profileSub?.cancel();
      _workspacesSub = null;
      _profileSub = null;
      emit(const MainState());
      return;
    }

    add(MainInitEvent());
  }

  void _onCurrentUserProfileUpdated(
    CurrentUserProfileUpdatedEvent event,
    Emitter<MainState> emit,
  ) {
    emit(state.copyWith(profileResult: ApiResult.data(event.profile)));
  }

  void _onCurrentUserProfileError(
    CurrentUserProfileErrorEvent event,
    Emitter<MainState> emit,
  ) {
    emit(state.copyWith(profileResult: ApiResult.error(event.message)));
  }

  Future<void> _onLoadDashboardMetrics(
    LoadDashboardMetricsEvent event,
    Emitter<MainState> emit,
  ) async {
    try {
      final documentsCount = await _repository.fetchDocumentsCount();
      add(DocumentsCountUpdatedEvent(documentsCount));
    } catch (e) {
      log.w('Не удалось загрузить метрику документов: $e');
    }
  }

  void _onDocumentsCountUpdated(
    DocumentsCountUpdatedEvent event,
    Emitter<MainState> emit,
  ) {
    emit(state.copyWith(documentsCount: event.count));
  }

  void _onWorkspacesUpdated(WorkspacesUpdatedEvent event, Emitter<MainState> emit) {
    emit(state.copyWith(workspacesResult: ApiResult.data(event.workspaces)));
  }

  Future<void> _onCreateWorkspace(CreateWorkspaceEvent event, Emitter<MainState> emit) async {
    emit(state.copyWith(actionResult: const ApiResult.loading()));
    try {
      await _repository.createWorkspace(title: event.title, description: event.description);
      emit(state.copyWith(actionResult: const ApiResult.data(null)));
      event.onComplete?.call();
    } catch (e) {
      emit(state.copyWith(actionResult: ApiResult.error(e.toString())));
    }
  }

  Future<void> _onDeleteWorkspace(DeleteWorkspaceEvent event, Emitter<MainState> emit) async {
    try {
      await _repository.deleteWorkspace(event.workspaceId);
    } catch (e) {
      log.w('Ошибка при удалении workspace: $e');
    }
  }

  Future<void> _onUpdateWorkspaceStatus(UpdateWorkspaceStatusEvent event, Emitter<MainState> emit) async {
    try {
      await _repository.updateWorkspaceStatus(event.workspaceId, event.status);
    } catch (e) {
      log.w('Ошибка при обновлении статуса workspace: $e');
    }
  }

  @override
  Future<void> close() {
    _workspacesSub?.cancel();
    _profileSub?.cancel();
    _authSub?.cancel();
    return super.close();
  }
}

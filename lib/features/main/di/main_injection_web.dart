import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../document/presentation/bloc/document_editor_bloc.dart';
import '../../workspace/data/datasources/workspace_content_remote_data_source.dart';
import '../../workspace/data/repositories/workspace_content_repository_web_impl.dart';
import '../../workspace/domain/repositories/workspace_content_repository.dart';
import '../../workspace/presentation/bloc/workspace_content_bloc.dart';
import '../../workspace/presentation/bloc/workspace_members_bloc.dart';
import '../data/datasources/workspace_remote_data_source.dart';
import '../data/repositories/workspace_repository_web_impl.dart';
import '../domain/repositories/workspace_repository.dart';
import '../presentation/bloc/main_bloc.dart';

final sl = GetIt.instance;

void initMainDI() {
  // --- Workspaces (network-only for web) ---
  sl.registerLazySingleton(() => WorkspaceRemoteDataSource(sl()));
  sl.registerLazySingleton<WorkspaceRepository>(
    () => WorkspaceRepositoryWebImpl(sl()),
  );
  sl.registerFactory(() => MainBloc(sl()));

  // --- Workspace Content (network-only for web) ---
  sl.registerLazySingleton(() => WorkspaceContentRemoteDataSource(sl()));
  sl.registerLazySingleton<WorkspaceContentRepository>(
    () => WorkspaceContentRepositoryWebImpl(
      sl(),
      sl<SupabaseClient>(),
    ),
  );
  sl.registerFactoryParam<WorkspaceContentBloc, String, dynamic>(
    (workspaceId, _) => WorkspaceContentBloc(sl(), workspaceId),
  );
  sl.registerFactoryParam<DocumentEditorBloc, String, dynamic>(
    (documentId, _) => DocumentEditorBloc(sl(), documentId),
  );
  sl.registerFactoryParam<WorkspaceMembersBloc, String, dynamic>(
    (workspaceId, _) => WorkspaceMembersBloc(sl(), workspaceId),
  );
}

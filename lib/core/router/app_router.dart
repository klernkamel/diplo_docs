import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/auth/presentation/pages/auth_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/document/presentation/pages/document_editor_page.dart';
import '../../features/main/presentation/pages/main_page.dart';
import '../../features/workspace/presentation/pages/workspace_page.dart';

// Класс для преобразования Stream в Listenable для GoRouter
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
      (dynamic _) => notifyListeners(),
    );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

final appRouter = GoRouter(
  initialLocation: '/',
  refreshListenable: GoRouterRefreshStream(Supabase.instance.client.auth.onAuthStateChange),
  redirect: (context, state) {
    final session = Supabase.instance.client.auth.currentSession;
    final isPublicAuthRoute =
        state.uri.path == '/' || state.uri.path == '/register';
    
    if (session != null && isPublicAuthRoute) {
      return '/main';
    }
    
    if (session == null && !isPublicAuthRoute) {
      return '/';
    }
    
    return null;
  },
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const AuthPage(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(
      path: '/main',
      builder: (context, state) => const MainPage(),
      routes: [
        GoRoute(
          path: 'workspace/:id',
          builder: (context, state) {
            final workspaceId = state.pathParameters['id']!;
            return WorkspacePage(workspaceId: workspaceId);
          },
          routes: [
            GoRoute(
              path: 'folder/:folderId',
              builder: (context, state) {
                final workspaceId = state.pathParameters['id']!;
                final folderId = state.pathParameters['folderId']!;
                final folderName = state.extra as String?;
                return WorkspacePage(workspaceId: workspaceId, folderId: folderId, folderName: folderName);
              },
            ),
            GoRoute(
              path: 'document/:docId',
              builder: (context, state) {
                final documentId = state.pathParameters['docId']!;
                return DocumentEditorPage(documentId: documentId);
              },
            ),
          ],
        ),
      ],
    ),
  ],
);

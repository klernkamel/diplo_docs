import 'dart:async';
import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PinnedDocumentItem {
  const PinnedDocumentItem({
    required this.documentId,
    required this.workspaceId,
    required this.title,
  });

  final String documentId;
  final String workspaceId;
  final String title;

  Map<String, dynamic> toJson() => {
        'document_id': documentId,
        'workspace_id': workspaceId,
        'title': title,
      };

  factory PinnedDocumentItem.fromJson(Map<String, dynamic> json) {
    return PinnedDocumentItem(
      documentId: json['document_id'] as String? ?? '',
      workspaceId: json['workspace_id'] as String? ?? '',
      title: json['title'] as String? ?? 'Без названия',
    );
  }
}

class PinnedDocumentsCubit extends Cubit<List<PinnedDocumentItem>> {
  PinnedDocumentsCubit(this._prefs, this._supabase) : super(const []) {
    _reloadForCurrentUser();
    _authSub = _supabase.auth.onAuthStateChange.listen((_) {
      _reloadForCurrentUser();
    });
  }

  static const _storageKeyPrefix = 'pinned_documents_v1';
  final SharedPreferences _prefs;
  final SupabaseClient _supabase;
  StreamSubscription<AuthState>? _authSub;
  String? _currentUserId;

  bool isPinned(String documentId) {
    return state.any((item) => item.documentId == documentId);
  }

  Future<void> pin({
    required String documentId,
    required String workspaceId,
    required String title,
  }) async {
    if (_currentUserId == null) return;
    if (documentId.isEmpty || workspaceId.isEmpty) return;
    if (isPinned(documentId)) return;

    final updated = <PinnedDocumentItem>[
      PinnedDocumentItem(
        documentId: documentId,
        workspaceId: workspaceId,
        title: title.trim().isEmpty ? 'Без названия' : title.trim(),
      ),
      ...state,
    ];
    emit(updated);
    await _save(updated);
  }

  Future<void> unpin(String documentId) async {
    if (_currentUserId == null) return;
    final updated =
        state.where((item) => item.documentId != documentId).toList();
    emit(updated);
    await _save(updated);
  }

  Future<void> toggle({
    required String documentId,
    required String workspaceId,
    required String title,
  }) async {
    if (isPinned(documentId)) {
      await unpin(documentId);
      return;
    }
    await pin(
      documentId: documentId,
      workspaceId: workspaceId,
      title: title,
    );
  }

  void _reloadForCurrentUser() {
    final userId = _supabase.auth.currentUser?.id;
    _currentUserId = userId;
    if (userId == null) {
      emit(const []);
      return;
    }

    final raw = _prefs.getString(_keyForUser(userId));
    if (raw == null || raw.isEmpty) return;
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      final items = decoded
          .whereType<Map>()
          .map((json) => PinnedDocumentItem.fromJson(
                Map<String, dynamic>.from(json),
              ))
          .where((item) => item.documentId.isNotEmpty && item.workspaceId.isNotEmpty)
          .toList();
      emit(items);
    } catch (_) {
      emit(const []);
    }
  }

  Future<void> _save(List<PinnedDocumentItem> items) {
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    final userId = _currentUserId;
    if (userId == null) {
      return Future.value();
    }
    return _prefs.setString(_keyForUser(userId), encoded);
  }

  String _keyForUser(String userId) => '$_storageKeyPrefix:$userId';

  @override
  Future<void> close() async {
    await _authSub?.cancel();
    return super.close();
  }
}

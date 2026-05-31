import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/remote/folder_model.dart';
import '../../../document/data/models/remote/document_model.dart';
import '../../../../core/utils/logger.dart';

class WorkspaceContentRemoteDataSource {
  final SupabaseClient _supabase;

  WorkspaceContentRemoteDataSource(this._supabase);

  Future<List<FolderModel>> getFolders(String workspaceId) async {
    log.i('Получение папок из Supabase для $workspaceId');
    final response = await _supabase
        .from('folders')
        .select()
        .eq('workspace_id', workspaceId)
        .order('created_at');
    return response.map((e) => FolderModel.fromJson(e)).toList();
  }

  Future<List<DocumentModel>> getDocuments(String workspaceId) async {
    log.i('Получение документов из Supabase для $workspaceId');
    final response = await _supabase
        .from('documents')
        .select()
        .eq('workspace_id', workspaceId)
        .order('created_at');
    return response.map((e) => DocumentModel.fromJson(e)).toList();
  }

  Future<void> createFolder(Map<String, dynamic> data) async {
    log.i('Отправка папки в Supabase...');
    await _supabase.from('folders').insert(data);
  }

  Future<void> createDocument(Map<String, dynamic> data) async {
    log.i('Отправка документа в Supabase...');
    await _supabase.from('documents').insert(data);
  }

  Future<void> updateDocument(String documentId, Map<String, dynamic> data) async {
    log.i('Обновление документа в Supabase...');
    final response = await _supabase.from('documents').update(data).eq('id', documentId).select();
    if (response.isEmpty) {
      throw Exception('Ошибка обновления: недостаточно прав (RLS) или документ не найден');
    }
  }

  Future<void> updateFolder(String folderId, Map<String, dynamic> data) async {
    log.i('Обновление папки в Supabase...');
    final response = await _supabase.from('folders').update(data).eq('id', folderId).select();
    if (response.isEmpty) throw Exception('Ошибка доступа RLS: недостаточно прав');
  }

  Future<void> deleteFolder(String folderId) async {
    log.i('Безвозвратное удаление папки из Supabase...');
    final response = await _supabase.from('folders').delete().eq('id', folderId).select();
    if (response.isEmpty) throw Exception('Ошибка доступа RLS: недостаточно прав');
  }

  Future<void> deleteDocument(String documentId) async {
    log.i('Безвозвратное удаление документа из Supabase...');
    final response = await _supabase.from('documents').delete().eq('id', documentId).select();
    if (response.isEmpty) throw Exception('Ошибка доступа RLS: недостаточно прав');
  }

  Future<DocumentModel?> getDocumentById(String documentId) async {
    log.i('Скачиваем документ $documentId из Supabase...');
    final response = await _supabase
        .from('documents')
        .select()
        .eq('id', documentId)
        .maybeSingle();
    if (response == null) return null;
    return DocumentModel.fromJson(response);
  }
}

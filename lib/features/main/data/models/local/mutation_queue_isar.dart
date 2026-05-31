import 'package:isar/isar.dart';

part 'mutation_queue_isar.g.dart';

@collection
class MutationQueueIsar {
  Id id = Isar.autoIncrement;

  late DateTime createdAt;
  
  /// Тип операции: 'insert', 'update', 'delete'
  late String operationType;
  
  /// Целевая таблица в Supabase: 'workspaces', 'folders', 'documents'
  late String tableName;
  
  /// UUID строки, которая изменяется
  late String syncId;
  
  /// Сериализованные изменения (JSON-строка)
  late String payload;
  
  /// Статус мутации: 'pending', 'processing', 'failed'
  @Index()
  late String status;
  
  /// Сколько раз пытались отправить на сервер (для retry-политик)
  int retryCount = 0;
}

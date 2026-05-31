import 'package:isar/isar.dart';

part 'document_isar.g.dart';

@collection
class DocumentIsar {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String syncId;

  late DateTime createdAt;
  late DateTime updatedAt;

  late String title;
  
  @Index()
  late String workspaceId;

  @Index()
  String? folderId;

  late String authorId;
  late String status; 
  
  /// Храним JSON строку, так как Isar пока не поддерживает Map встроенно
  late String metadata; 

  late String content;
  
  /// Хранит JSON массив операций DeltaDiff, которые еще не были отправлены на сервер
  List<String> unpushedDeltas = [];
  
  bool isSynced = true;
}

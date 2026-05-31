import 'logger.dart';

class IsarDatabase {
  dynamic get isar =>
      throw UnsupportedError('Isar недоступен в web network-only режиме');

  Future<void> init() async {
    log.i('🌐 Web mode: локальная БД отключена, используем только сеть');
  }

  Future<void> clearAll() async {
    // В web режиме очищать нечего: локальное хранилище Isar не используется.
  }
}

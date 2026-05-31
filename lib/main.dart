import 'package:flutter/material.dart';
import 'app.dart';
import 'core/di/injection.dart';
import 'core/services/sync_service.dart';

void main() async {
  // Эта строка обязательна, если перед runApp выполняются асинхронные задачи
  WidgetsFlutterBinding.ensureInitialized();

  // Инициализация Dependency Injection
  await initDI();

  // Запуск демона фоновой синхронизации
  sl<SyncService>().init();

  runApp(const App());
}

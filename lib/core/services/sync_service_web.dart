import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../utils/local_storage.dart';
import '../utils/logger.dart';

class SyncService {
  SyncService(Connectivity _, SupabaseClient __, IsarDatabase ___);

  void init() {
    log.i('🌐 Web mode: фоновой Isar SyncService отключен');
  }

  void dispose() {
    // no-op
  }
}

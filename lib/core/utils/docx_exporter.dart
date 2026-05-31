import 'dart:typed_data';

import 'docx_exporter_stub.dart'
    if (dart.library.js) 'docx_exporter_web.dart'
    if (dart.library.io) 'docx_exporter_native.dart';

class DocxExporter {
  static Future<String?> saveDocx({
    required String fileName,
    required Uint8List bytes,
  }) {
    return getDocxExporter().saveDocx(fileName: fileName, bytes: bytes);
  }
}

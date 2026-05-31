import 'docx_importer_stub.dart'
    if (dart.library.js) 'docx_importer_web.dart'
    if (dart.library.io) 'docx_importer_native.dart';

import 'dart:typed_data';

class DocxImporter {
  static Future<String?> convertToHtml(Uint8List bytes) {
    return getDocxImporter().convertToHtml(bytes);
  }
}

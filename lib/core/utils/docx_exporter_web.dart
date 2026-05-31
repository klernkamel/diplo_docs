import 'dart:html' as html;
import 'dart:typed_data';

import 'docx_exporter_stub.dart';

class _DocxExporterWeb implements DocxExporterPlatform {
  @override
  Future<String?> saveDocx({
    required String fileName,
    required Uint8List bytes,
  }) async {
    final safeName = _normalizeName(fileName);
    final blob = html.Blob(
      [bytes],
      'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    );
    final url = html.Url.createObjectUrlFromBlob(blob);

    final anchor = html.AnchorElement(href: url)
      ..download = safeName
      ..style.display = 'none';

    html.document.body?.append(anchor);
    anchor.click();
    anchor.remove();
    html.Url.revokeObjectUrl(url);
    return null;
  }

  String _normalizeName(String fileName) {
    final cleaned = fileName.trim().isEmpty ? 'document' : fileName.trim();
    final withoutInvalid = cleaned.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
    return withoutInvalid.toLowerCase().endsWith('.docx')
        ? withoutInvalid
        : '$withoutInvalid.docx';
  }
}

DocxExporterPlatform getDocxExporter() => _DocxExporterWeb();

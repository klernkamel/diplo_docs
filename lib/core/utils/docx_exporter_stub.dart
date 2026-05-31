import 'dart:typed_data';

abstract class DocxExporterPlatform {
  Future<String?> saveDocx({
    required String fileName,
    required Uint8List bytes,
  });
}

DocxExporterPlatform getDocxExporter() => throw UnsupportedError(
      'Docx export is not supported on this platform.',
    );

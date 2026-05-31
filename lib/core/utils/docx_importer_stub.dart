import 'dart:typed_data';

abstract class DocxImporterPlatform {
  Future<String?> convertToHtml(Uint8List bytes);
}

DocxImporterPlatform getDocxImporter() => throw UnsupportedError('Cannot create an importer without the packages dart:html or dart:io');

import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';

import 'docx_exporter_stub.dart';

class _DocxExporterNative implements DocxExporterPlatform {
  @override
  Future<String?> saveDocx({
    required String fileName,
    required Uint8List bytes,
  }) async {
    final safeName = _normalizeName(fileName);

    // Prefer "Save as..." so user can choose folder/name.
    try {
      final selectedPath = await FilePicker.saveFile(
        dialogTitle: 'Сохранить DOCX',
        fileName: safeName,
        type: FileType.custom,
        allowedExtensions: const ['docx'],
        bytes: bytes,
      );
      if (selectedPath != null && selectedPath.trim().isNotEmpty) {
        // On Android/iOS plugin may already persist bytes when provided.
        // If path is returned, we use it for user feedback.
        final file = File(selectedPath);
        if (!(await file.exists())) {
          await file.writeAsBytes(bytes, flush: true);
        }
        return file.path;
      }
    } catch (_) {
      // Some platforms don't support picker save dialog.
      // Fall back to app documents directory below.
    }

    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/$safeName');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  String _normalizeName(String fileName) {
    final cleaned = fileName.trim().isEmpty ? 'document' : fileName.trim();
    final withoutInvalid = cleaned.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
    return withoutInvalid.toLowerCase().endsWith('.docx')
        ? withoutInvalid
        : '$withoutInvalid.docx';
  }
}

DocxExporterPlatform getDocxExporter() => _DocxExporterNative();

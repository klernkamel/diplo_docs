import 'dart:async';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:js_util' as js_util;
import 'dart:typed_data';
import 'docx_importer_stub.dart';
import 'logger.dart';

class DocxImporterWeb implements DocxImporterPlatform {
  @override
  Future<String?> convertToHtml(Uint8List bytes) async {
    try {
      log.d('DocxImporterWeb: Инициализация. Ищем mammoth в window...');
      final mammoth = js_util.getProperty(html.window, 'mammoth');
      if (mammoth == null) throw Exception('mammoth.js is not loaded into the browser window');
      log.d('DocxImporterWeb: Библиотека mammoth.js успешно найдена.');

      final options = js_util.newObject();
      log.d('DocxImporterWeb: Передача файла (${bytes.length} байт) как ArrayBuffer в JS...');
      js_util.setProperty(options, 'arrayBuffer', bytes.buffer);

      log.d('DocxImporterWeb: Вызов метода mammoth.convertToHtml...');
      final promise = js_util.callMethod(mammoth, 'convertToHtml', [options]);
      final result = await js_util.promiseToFuture(promise);
      
      if (result != null) {
        final value = js_util.getProperty(result, 'value');
        log.d('DocxImporterWeb: Успешная конвертация, получено ${value?.toString().length ?? 0} символов HTML.');
        return value;
      }
      log.w('DocxImporterWeb: Конвертация вернула null.');
      return null;
    } catch (e, stacktrace) {
      log.e('DocxImporterWeb: Ошибка конвертации в браузере: \$e', error: e, stackTrace: stacktrace);
      throw Exception('Ошибка конвертации в браузере: \$e');
    }
  }
}

DocxImporterPlatform getDocxImporter() => DocxImporterWeb();

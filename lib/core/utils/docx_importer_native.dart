import 'dart:async';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'docx_importer_stub.dart';
import 'logger.dart';

class DocxImporterNative implements DocxImporterPlatform {
  @override
  Future<String?> convertToHtml(Uint8List bytes) async {
    log.d('DocxImporterNative: Инициализация HeadlessInAppWebView...');
    
    final mammothScript = await rootBundle.loadString('assets/js/mammoth.browser.min.js');
    final completer = Completer<String?>();
    
    final initialHtml = '''
      <!DOCTYPE html>
      <html>
      <head>
        <meta charset="utf-8">
        <script>
          $mammothScript
        </script>
      </head>
      <body></body>
      </html>
    ''';

    HeadlessInAppWebView? headlessWebView;
    
    headlessWebView = HeadlessInAppWebView(
      initialData: InAppWebViewInitialData(data: initialHtml),
      initialSettings: InAppWebViewSettings(javaScriptEnabled: true),
      onWebViewCreated: (controller) {
        log.d('DocxImporterNative: WebView создана. Настройка хендлеров...');
        controller.addJavaScriptHandler(handlerName: 'mammothResult', callback: (args) {
          log.d('DocxImporterNative: Получено сообщение mammothResult.');
          if (!completer.isCompleted) {
            completer.complete(args[0] as String);
          }
        });

        controller.addJavaScriptHandler(handlerName: 'mammothError', callback: (args) {
          log.e('DocxImporterNative: mammothError: \${args[0]}');
          if (!completer.isCompleted) {
            completer.completeError(Exception(args[0].toString()));
          }
        });
      },
      onLoadStop: (controller, url) async {
        log.d('DocxImporterNative: WebView загружена. Инжектируем Base64 и вызываем convertToHtml...');
        try {
          final base64String = base64Encode(bytes);
          const runScript = '''
            try {
              var binaryString = atob("VAR_BASE64");
              var bytes = new Uint8Array(binaryString.length);
              for (var i = 0; i < binaryString.length; i++) {
                  bytes[i] = binaryString.charCodeAt(i);
              }
              
              mammoth.convertToHtml({arrayBuffer: bytes.buffer}).then(function(result) {
                  window.flutter_inappwebview.callHandler('mammothResult', JSON.stringify({html: result.value}));
              }).catch(function(err) {
                  window.flutter_inappwebview.callHandler('mammothError', err.message);
              });
            } catch (e) {
              window.flutter_inappwebview.callHandler('mammothError', e.message);
            }
          ''';
          
          final injectedScript = runScript.replaceFirst('VAR_BASE64', base64String);
          await controller.evaluateJavascript(source: injectedScript);
          log.d('DocxImporterNative: Скрипт запущен, ожидаем Promise...');
        } catch (e) {
          if (!completer.isCompleted) {
            completer.completeError(e);
          }
        }
      },
      onConsoleMessage: (controller, consoleMessage) {
        log.d('DocxImporterNative (JS Console): \${consoleMessage.message}');
      },
    );

    try {
      log.d('DocxImporterNative: Запуск headlessWebView.run()...');
      await headlessWebView.run();
      
      final resultData = await completer.future;
      if (resultData != null) {
        final decodedMap = jsonDecode(resultData);
        final htmlContent = decodedMap['html'] as String?;
        log.d('DocxImporterNative: Успешно извлечен HTML. Длина: \${htmlContent?.length ?? 0}');
        return htmlContent;
      }
      
      return null;
    } catch (e, stacktrace) {
      log.e('DocxImporterNative: Критическая ошибка', error: e, stackTrace: stacktrace);
      rethrow;
    } finally {
      log.d('DocxImporterNative: Выгрузка headlessWebView...');
      await headlessWebView.dispose();
    }
  }
}

DocxImporterPlatform getDocxImporter() => DocxImporterNative();

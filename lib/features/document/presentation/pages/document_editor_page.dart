import 'dart:convert';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/docx_exporter.dart';
import '../../../main/di/main_injection.dart';
import '../bloc/document_editor_bloc.dart';
import '../bloc/document_editor_event.dart';
import '../bloc/document_editor_state.dart';

class DocumentEditorPage extends StatefulWidget {
  final String documentId;

  const DocumentEditorPage({super.key, required this.documentId});

  @override
  State<DocumentEditorPage> createState() => _DocumentEditorPageState();
}

class _DocumentEditorPageState extends State<DocumentEditorPage> {
  QuillController? _controller;
  final TextEditingController _titleController = TextEditingController();
  bool _isTitleInitialized = false;
  bool _showAuthors = false;
  bool _isExportingDocx = false;

  final Map<String, Color> _authorColors = {};

  Color _getAuthorColor(dynamic authorVal, bool isDarkMode) {
    final authorId = authorVal.toString();
    final cacheKey = '$authorId|${isDarkMode ? 'dark' : 'light'}';
    if (_authorColors.containsKey(cacheKey)) {
      return _authorColors[cacheKey]!;
    }

    // Deterministic palette: same author -> same color across rebuilds.
    final hue = (authorId.hashCode % 360).abs().toDouble();
    final color = HSLColor.fromAHSL(
      isDarkMode ? 0.42 : 0.30,
      hue,
      0.78,
      isDarkMode ? 0.62 : 0.48,
    ).toColor();

    _authorColors[cacheKey] = color;
    return color;
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _exportToDocx(BuildContext context) async {
    if (_isExportingDocx) return;

    setState(() {
      _isExportingDocx = true;
    });

    try {
      final rawFileName = _titleController.text.trim().isEmpty
          ? 'document'
          : _titleController.text.trim();
      final response = await Supabase.instance.client.functions.invoke(
        'export_document_docx',
        body: {
          'document_id': widget.documentId,
          'file_name': rawFileName,
        },
      );

      if (response.status != 200) {
        throw Exception('Edge function error (${response.status}): ${response.data}');
      }

      final payload = Map<String, dynamic>.from(response.data as Map);
      final base64 = payload['file_base64'] as String?;
      final fileName = (payload['file_name'] as String?) ?? '$rawFileName.docx';

      if (base64 == null || base64.isEmpty) {
        throw Exception('Edge function returned empty docx payload');
      }

      final bytes = base64Decode(base64);
      final savedPath = await DocxExporter.saveDocx(
        fileName: fileName,
        bytes: bytes,
      );

      if (!mounted) return;
      final info = (savedPath == null || savedPath.isEmpty)
          ? 'Файл скачан в браузере'
          : 'Файл сохранен: $savedPath';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('DOCX экспортирован. $info'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Не удалось экспортировать DOCX: $e'),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isExportingDocx = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final appBarForeground =
        theme.appBarTheme.foregroundColor ?? colorScheme.onPrimary;

    return BlocProvider(
      create: (context) =>
          sl<DocumentEditorBloc>(param1: widget.documentId)
            ..add(const DocumentEditorEvent.loadDocument()),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          title: BlocBuilder<DocumentEditorBloc, DocumentEditorState>(
            builder: (context, state) {
              final isLoaded = state.documentResult.maybeWhen(
                data: (_) => true,
                orElse: () => false,
              );

              if (!isLoaded)
                return Text(
                  'Загрузка...',
                  style: textTheme.titleMedium?.copyWith(
                    color: appBarForeground,
                  ),
                );

              return Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _titleController,
                      style: textTheme.titleLarge?.copyWith(
                        color: appBarForeground,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                        hintText: 'Без названия',
                        hintStyle: textTheme.titleLarge?.copyWith(
                          color: appBarForeground.withValues(alpha: 0.75),
                        ),
                      ),
                      onChanged: (text) {
                        context.read<DocumentEditorBloc>().add(
                          DocumentEditorEvent.titleChanged(text),
                        );
                      },
                    ),
                  ),
                  if (state.isSaving)
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.sunsetOrange,
                        ),
                      ),
                    ),
                  IconButton(
                    icon: Icon(
                      _showAuthors ? Icons.visibility : Icons.visibility_off,
                      color: _showAuthors
                          ? AppColors.sunsetOrange
                          : appBarForeground.withValues(alpha: 0.8),
                    ),
                    tooltip: 'Показать авторов',
                    onPressed: () {
                      setState(() {
                        _showAuthors = !_showAuthors;
                      });
                    },
                  ),
                  IconButton(
                    tooltip: 'Экспорт в DOCX',
                    onPressed: _isExportingDocx ? null : () => _exportToDocx(context),
                    icon: _isExportingDocx
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.sunsetOrange,
                            ),
                          )
                        : Icon(
                            Icons.download_outlined,
                            color: appBarForeground.withValues(alpha: 0.85),
                          ),
                  ),
                ],
              );
            },
          ),
        ),
        body: BlocConsumer<DocumentEditorBloc, DocumentEditorState>(
          listenWhen: (prev, current) =>
              prev.documentResult != current.documentResult,
          listener: (context, state) {
            state.documentResult.maybeWhen(
              data: (doc) {
                if (!_isTitleInitialized) {
                  _titleController.text = doc.title;
                  _isTitleInitialized = true;
                }
                if (_controller == null) {
                  try {
                    final decoded = jsonDecode(doc.content);
                    _controller = QuillController(
                      document: Document.fromJson(decoded),
                      selection: const TextSelection.collapsed(offset: 0),
                    );
                    _controller!.document.changes.listen((event) {
                      if (!mounted) return;
                      if (event.source != ChangeSource.local) return;

                      final diffJson = jsonEncode(event.change.toJson());
                      debugPrint(
                        '🔵 [EditorPage] Quill change detected, dispatching to Bloc...',
                      );
                      context.read<DocumentEditorBloc>().add(
                        DocumentEditorEvent.contentChanged(diffJson),
                      );
                    });
                  } catch (e) {
                    _controller = QuillController.basic();
                  }
                  setState(() {});
                }
              },
              orElse: () {},
            );
          },
          builder: (context, state) {
            return state.documentResult.when(
              init: () => const SizedBox(),
              loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.sunsetOrange),
              ),
              error: (msg) => Center(child: Text(msg)),
              data: (doc) {
                if (_controller == null) return const SizedBox();
                return Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: QuillSimpleToolbar(
                        controller: _controller!,
                        config: QuillSimpleToolbarConfig(
                          multiRowsDisplay: false,
                          showDividers: true,
                          showFontFamily: true,
                          showFontSize: true,
                          showBoldButton: true,
                          showItalicButton: true,
                          showUnderLineButton: true,
                          showStrikeThrough: true,
                          showInlineCode: true,
                          showColorButton: true,
                          showBackgroundColorButton: true,
                          showClearFormat: true,
                          showHeaderStyle: true,
                          showAlignmentButtons: true,
                          showLeftAlignment: true,
                          showCenterAlignment: true,
                          showRightAlignment: true,
                          showJustifyAlignment: true,
                          showListNumbers: true,
                          showListBullets: true,
                          showListCheck: true,
                          showSubscript: true,
                          showSuperscript: true,
                          showIndent: true,
                          showQuote: true,
                          showCodeBlock: true,
                          showLink: true,
                          showSearchButton: true,
                          showUndo: true,
                          showRedo: true,
                          showDirection: true,
                          showLineHeightButton: true,
                          color: theme.colorScheme.surface,
                          sectionDividerColor: colorScheme.onSurface.withValues(alpha: 0.14),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        color: theme.scaffoldBackgroundColor,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: DefaultTextStyle.merge(
                          style: textTheme.bodyLarge?.copyWith(
                                color: colorScheme.onSurface,
                              ) ??
                              TextStyle(color: colorScheme.onSurface),
                          child: QuillEditor.basic(
                            controller: _controller!,
                            config: QuillEditorConfig(
                              customStyleBuilder: (attribute) {
                                if (_showAuthors && attribute.key == 'author') {
                                  final markerColor = _getAuthorColor(
                                    attribute.value,
                                    theme.brightness == Brightness.dark,
                                  );
                                  return TextStyle(
                                    color: colorScheme.onSurface,
                                    backgroundColor: markerColor,
                                    decoration: TextDecoration.underline,
                                    decorationColor: markerColor.withValues(alpha: 0.95),
                                    decorationThickness: 1.2,
                                  );
                                }
                                return const TextStyle();
                              },
                              customRecognizerBuilder: (attribute, leaf) {
                                if (_showAuthors &&
                                    attribute.key == 'authorEmail') {
                                  return TapGestureRecognizer()
                                    ..onTap = () {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).clearSnackBars();
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Изменено: ${attribute.value}',
                                            style: TextStyle(
                                              color: colorScheme.onInverseSurface,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          duration: const Duration(seconds: 2),
                                          behavior: SnackBarBehavior.floating,
                                          margin: const EdgeInsets.all(12),
                                          backgroundColor: colorScheme.inverseSurface,
                                        ),
                                      );
                                    };
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}

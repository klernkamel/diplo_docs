import 'dart:convert';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_quill_delta_from_html/flutter_quill_delta_from_html.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/state/pinned_documents_cubit.dart';
import '../../../../core/utils/app_status.dart';
import '../../../../core/utils/docx_importer.dart';
import '../../../../core/utils/logger.dart';
import '../../../main/di/main_injection.dart';
import '../bloc/workspace_content_bloc.dart';
import '../bloc/workspace_content_event.dart';
import '../bloc/workspace_content_state.dart';
import '../bloc/workspace_members_bloc.dart';
import '../bloc/workspace_members_event.dart';
import '../widgets/workspace_members_sheet.dart';

class WorkspacePage extends StatelessWidget {
  final String workspaceId;
  final String? folderId;
  final String? folderName;

  const WorkspacePage({
    super.key,
    required this.workspaceId,
    this.folderId,
    this.folderName,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final pinnedDocumentIds = context
        .watch<PinnedDocumentsCubit>()
        .state
        .map((item) => item.documentId)
        .toSet();

    return BlocProvider(
      create: (context) =>
          sl<WorkspaceContentBloc>(param1: workspaceId)
            ..add(WorkspaceContentEvent.init(parentFolderId: folderId)),
      child: Scaffold(
        appBar: AppBar(
          title: Text(folderName ?? 'Workspace'),
          actions: [
            IconButton(
              icon: const Icon(
                Icons.people_outline,
                color: AppColors.sunsetOrange,
              ),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: colorScheme.surface,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  builder: (_) => BlocProvider(
                    create: (ctx) =>
                        sl<WorkspaceMembersBloc>(param1: workspaceId)
                          ..add(FetchMembersEvent()),
                    child: const WorkspaceMembersSheet(),
                  ),
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<WorkspaceContentBloc, WorkspaceContentState>(
          builder: (context, state) {
            final folders =
                state.foldersResult.whenOrNull(data: (d) => d) ?? [];
            final docs = state.documentsResult.whenOrNull(data: (d) => d) ?? [];

            final isFoldersLoading = state.foldersResult.maybeWhen(
              loading: () => true,
              orElse: () => false,
            );
            final isDocsLoading = state.documentsResult.maybeWhen(
              loading: () => true,
              orElse: () => false,
            );

            if (isFoldersLoading && isDocsLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.sunsetOrange),
              );
            }

            if (folders.isEmpty && docs.isEmpty) {
              return Center(
                child: Text(
                  'Здесь пока пусто. Создайте папку или документ!',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              );
            }

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (folders.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0, top: 8.0),
                    child: Text(
                      'Папки',
                      style: textTheme.titleSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ...folders.map(
                    (f) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _WorkspaceContentCard(
                        title: f.title,
                        status: f.status,
                        kind: _WorkspaceContentKind.folder,
                        onTap: () {
                          context.push(
                            '/main/workspace/$workspaceId/folder/${f.id}',
                            extra: f.title,
                          );
                        },
                        onArchive: () {
                          context.read<WorkspaceContentBloc>().add(
                            WorkspaceContentEvent.updateFolderStatus(
                              f.id,
                              'archived',
                            ),
                          );
                        },
                        onPublish: () {
                          context.read<WorkspaceContentBloc>().add(
                            WorkspaceContentEvent.updateFolderStatus(
                              f.id,
                              'published',
                            ),
                          );
                        },
                        onDelete: () {
                          context.read<WorkspaceContentBloc>().add(
                            WorkspaceContentEvent.deleteFolder(f.id),
                          );
                        },
                      ),
                    ),
                  ),
                  Divider(color: theme.dividerColor),
                ],

                if (docs.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0, top: 8.0),
                    child: Text(
                      'Документы',
                      style: textTheme.titleSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ...docs.map(
                    (d) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _WorkspaceContentCard(
                        title: d.title,
                        status: d.status,
                        kind: _WorkspaceContentKind.document,
                        isPinned: pinnedDocumentIds.contains(d.id),
                        onTap: () {
                          context.go(
                            '/main/workspace/$workspaceId/document/${d.id}',
                          );
                        },
                        onArchive: () {
                          context.read<WorkspaceContentBloc>().add(
                            WorkspaceContentEvent.updateDocumentStatus(
                              d.id,
                              'archived',
                            ),
                          );
                        },
                        onPublish: () {
                          context.read<WorkspaceContentBloc>().add(
                            WorkspaceContentEvent.updateDocumentStatus(
                              d.id,
                              'published',
                            ),
                          );
                        },
                        onDelete: () {
                          context.read<WorkspaceContentBloc>().add(
                            WorkspaceContentEvent.deleteDocument(d.id),
                          );
                        },
                        onTogglePin: () {
                          context.read<PinnedDocumentsCubit>().toggle(
                            documentId: d.id,
                            workspaceId: workspaceId,
                            title: d.title,
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
        floatingActionButton: _CreateContentFab(folderId: folderId),
      ),
    );
  }
}

enum _WorkspaceContentKind { folder, document }

class _WorkspaceContentCard extends StatefulWidget {
  const _WorkspaceContentCard({
    required this.title,
    required this.status,
    required this.kind,
    required this.onTap,
    required this.onArchive,
    required this.onPublish,
    required this.onDelete,
    this.isPinned = false,
    this.onTogglePin,
  });

  final String title;
  final String status;
  final _WorkspaceContentKind kind;
  final VoidCallback onTap;
  final VoidCallback onArchive;
  final VoidCallback onPublish;
  final VoidCallback onDelete;
  final bool isPinned;
  final VoidCallback? onTogglePin;

  @override
  State<_WorkspaceContentCard> createState() => _WorkspaceContentCardState();
}

class _WorkspaceContentCardState extends State<_WorkspaceContentCard> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final elevation = _isPressed ? 2.0 : (_isHovered ? 10.0 : 5.0);
    final yOffset = _isPressed ? 0.0 : (_isHovered ? -1.5 : 0.0);

    final accentColor = widget.kind == _WorkspaceContentKind.folder
        ? AppColors.sunsetOrange
        : AppColors.sunsetRed;
    final iconPath = widget.kind == _WorkspaceContentKind.folder
        ? 'assets/svg/folder.svg'
        : 'assets/svg/doc.svg';
    final kindLabel = widget.kind == _WorkspaceContentKind.folder ? 'Папка' : 'Документ';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOutCubic,
      transform: Matrix4.translationValues(0, yOffset, 0),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          onHover: (value) => setState(() => _isHovered = value),
          onHighlightChanged: (value) => setState(() => _isPressed = value),
          borderRadius: BorderRadius.circular(16),
          child: Ink(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _isHovered
                    ? accentColor.withValues(alpha: 0.30)
                    : colorScheme.onSurface.withValues(alpha: 0.08),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(
                    alpha: theme.brightness == Brightness.dark ? 0.25 : 0.09,
                  ),
                  blurRadius: elevation,
                  offset: Offset(0, elevation / 2),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: accentColor.withValues(alpha: 0.14),
                  child: SvgPicture.asset(
                    iconPath,
                    width: 20,
                    height: 20,
                    colorFilter: ColorFilter.mode(accentColor, BlendMode.srcIn),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          _WorkspaceContentStatusBadge(status: widget.status),
                          const SizedBox(width: 8),
                          Text(
                            kindLabel,
                            style: textTheme.labelSmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                          if (widget.kind == _WorkspaceContentKind.document &&
                              widget.isPinned) ...[
                            const SizedBox(width: 6),
                            Icon(
                              Icons.push_pin_rounded,
                              size: 14,
                              color: AppColors.sunsetOrange,
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  icon: Icon(Icons.more_vert, color: colorScheme.onSurfaceVariant),
                  onSelected: (value) {
                    if (value == 'archive') widget.onArchive();
                    if (value == 'delete') widget.onDelete();
                    if (value == 'publish') widget.onPublish();
                    if (value == 'pin') widget.onTogglePin?.call();
                  },
                  itemBuilder: (context) => [
                    if (widget.kind == _WorkspaceContentKind.document)
                      PopupMenuItem(
                        value: 'pin',
                        child: Text(
                          widget.isPinned
                              ? 'Открепить из sidebar'
                              : 'Закрепить в sidebar',
                        ),
                      ),
                    if (widget.status != AppStatus.published)
                      const PopupMenuItem(
                        value: 'publish',
                        child: Text('Опубликовать'),
                      ),
                    if (widget.status != AppStatus.archived)
                      const PopupMenuItem(
                        value: 'archive',
                        child: Text('В архив'),
                      ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Text(
                        'Удалить навсегда',
                        style: TextStyle(color: colorScheme.error),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WorkspaceContentStatusBadge extends StatelessWidget {
  const _WorkspaceContentStatusBadge({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (label, icon, color) = switch (status) {
      AppStatus.published => ('Опубликовано', Icons.public, Colors.green),
      AppStatus.archived => (
          'В архиве',
          Icons.archive_outlined,
          colorScheme.onSurfaceVariant,
        ),
      _ => ('Черновик', Icons.edit_note, AppColors.sunsetOrange),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _CreateContentFab extends StatelessWidget {
  final String? folderId;

  const _CreateContentFab({this.folderId});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        _showCreateDialog(context);
      },
      backgroundColor: AppColors.sunsetOrange,
      child: SvgPicture.asset(
        'assets/svg/folder_create.svg',
        width: 24,
        height: 24,
        colorFilter: const ColorFilter.mode(
          AppColors.textPrimaryDark,
          BlendMode.srcIn,
        ),
      ),
    );
  }

  void _showCreateDialog(BuildContext context) {
    final bloc = context.read<WorkspaceContentBloc>();
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    showModalBottomSheet(
      context: context,
      backgroundColor: colorScheme.surface,
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: SvgPicture.asset(
                  'assets/svg/folder_create.svg',
                  width: 24,
                  height: 24,
                  colorFilter: const ColorFilter.mode(
                    AppColors.sunsetOrange,
                    BlendMode.srcIn,
                  ),
                ),
                title: Text(
                  'Новая папка',
                  style: textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showCreationPrompt(context, bloc, true);
                },
              ),
              ListTile(
                leading: SvgPicture.asset(
                  'assets/svg/doc.svg',
                  width: 24,
                  height: 24,
                  colorFilter: const ColorFilter.mode(
                    AppColors.sunsetRed,
                    BlendMode.srcIn,
                  ),
                ),
                title: Text(
                  'Новый документ',
                  style: textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showCreationPrompt(context, bloc, false);
                },
              ),
              ListTile(
                leading: SvgPicture.asset(
                  'assets/svg/doc_upload.svg',
                  width: 24,
                  height: 24,
                  colorFilter: const ColorFilter.mode(
                    Colors.blue,
                    BlendMode.srcIn,
                  ),
                ),
                title: Text(
                  'Импорт DOCX',
                  style: textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _importDocx(context, bloc);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _importDocx(
    BuildContext context,
    WorkspaceContentBloc bloc,
  ) async {
    log.i('WorkspacePage: Начало воркфлоу импорта DOCX...');
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['docx'],
      withData: true,
    );

    if (result != null &&
        result.files.single.bytes != null &&
        context.mounted) {
      final file = result.files.single;
      log.i(
        'WorkspacePage: Выбран файл "${file.name}" (размер: ${file.size} байт). Открываем Loader...',
      );

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.surface,
          content: Row(
            children: [
              const CircularProgressIndicator(color: AppColors.sunsetOrange),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  'Импорт документа...',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ),
      );

      try {
        log.d('WorkspacePage: Передача файла в DocxImporter.convertToHtml...');
        final htmlContent = await DocxImporter.convertToHtml(file.bytes!);
        log.d(
          'WorkspacePage: Получен HTML ответ (Символов: ${htmlContent?.length ?? 0}).',
        );

        String? deltaJson;
        if (htmlContent != null && htmlContent.isNotEmpty) {
          log.d('WorkspacePage: Конвертация HTML -> Quill Delta...');
          final deltaList = HtmlToDelta().convert(htmlContent);
          final deltaMapList = deltaList.map((op) => op.toJson()).toList();
          if (deltaMapList.isNotEmpty) {
            deltaJson = jsonEncode(deltaMapList);
            log.d(
              'WorkspacePage: Delta успешно сформирована (Символов: ${deltaJson.length}).',
            );
          } else {
            log.w('WorkspacePage: Результат конвертации Delta пустой!');
          }
        } else {
          log.w('WorkspacePage: Не удалось получить HTML для файла.');
        }

        if (context.mounted) {
          log.d('WorkspacePage: Закрытие загрузчика...');
          Navigator.pop(context); // Закрываем Loader
        }

        final title = file.name.replaceAll('.docx', '');
        log.i(
          'WorkspacePage: Инициация создания документа в Bloc (Название: \$title).',
        );
        bloc.add(
          WorkspaceContentEvent.createDocument(
            title,
            folderId: folderId,
            content: deltaJson,
            onComplete: () {
              log.i(
                'WorkspacePage: Документ \$title успешно создан в хранилище.',
              );
            },
          ),
        );
      } catch (e, stacktrace) {
        log.e(
          'WorkspacePage: Ошибка завершения импорта DOCX',
          error: e,
          stackTrace: stacktrace,
        );
        if (context.mounted) {
          Navigator.pop(context); // Закрываем Loader при ошибке
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Ошибка импорта: \$e')));
        }
      }
    } else {
      log.i(
        'WorkspacePage: ИмпортDOCX отменен (пользователь не выбрал файл или данные недоступны).',
      );
    }
  }

  void _showCreationPrompt(
    BuildContext context,
    WorkspaceContentBloc bloc,
    bool isFolder,
  ) {
    final controller = TextEditingController();
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: colorScheme.surface,
        title: Text(
          isFolder ? 'Создать папку' : 'Создать документ',
          style: textTheme.titleLarge?.copyWith(color: colorScheme.onSurface),
        ),
        content: TextField(
          controller: controller,
          style: textTheme.bodyLarge?.copyWith(color: colorScheme.onSurface),
          decoration: InputDecoration(
            hintText: 'Название...',
            hintStyle: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Отмена',
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              final title = controller.text.trim();
              if (title.isNotEmpty) {
                if (isFolder) {
                  bloc.add(
                    WorkspaceContentEvent.createFolder(
                      title,
                      parentFolderId: folderId,
                      onComplete: () {},
                    ),
                  );
                } else {
                  bloc.add(
                    WorkspaceContentEvent.createDocument(
                      title,
                      folderId: folderId,
                      onComplete: () {},
                    ),
                  );
                }
              }
              Navigator.pop(context);
            },
            child: Text(
              'Создать',
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.sunsetOrange,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

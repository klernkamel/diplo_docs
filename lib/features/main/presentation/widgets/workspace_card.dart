import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../domain/entities/workspace_entity.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_status.dart';

class WorkspaceCard extends StatefulWidget {
  final WorkspaceEntity workspace;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final VoidCallback onArchive;
  final VoidCallback onPublish;

  const WorkspaceCard({
    super.key,
    required this.workspace,
    required this.onTap,
    required this.onDelete,
    required this.onArchive,
    required this.onPublish,
  });

  @override
  State<WorkspaceCard> createState() => _WorkspaceCardState();
}

class _WorkspaceCardState extends State<WorkspaceCard> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final workspace = widget.workspace;
    final initial = workspace.title.isNotEmpty
        ? workspace.title[0].toUpperCase()
        : '?';
    final elevation = _isPressed ? 2.0 : (_isHovered ? 12.0 : 6.0);
    final yOffset = _isPressed ? 0.0 : (_isHovered ? -2.0 : 0.0);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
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
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _isHovered
                    ? AppColors.sunsetOrange.withValues(alpha: 0.35)
                    : colorScheme.onSurface.withValues(alpha: 0.08),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(
                    alpha: theme.brightness == Brightness.dark ? 0.26 : 0.10,
                  ),
                  blurRadius: elevation,
                  offset: Offset(0, elevation / 2),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.sunsetRed.withValues(alpha: 0.15),
                  foregroundColor: AppColors.sunsetRed,
                  radius: 24,
                  child: Text(
                    initial,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        workspace.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      _WorkspaceStatusBadge(status: workspace.status),
                      if (workspace.description != null &&
                          workspace.description!.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          workspace.description!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _SyncStatusIcon(isSynced: workspace.isSynced),
                PopupMenuButton<String>(
                  icon: Icon(
                    Icons.more_vert,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  onSelected: (value) {
                    if (value == 'archive') widget.onArchive();
                    if (value == 'delete') widget.onDelete();
                    if (value == 'publish') widget.onPublish();
                  },
                  itemBuilder: (context) => [
                    if (workspace.status != AppStatus.published)
                      const PopupMenuItem(
                        value: 'publish',
                        child: Text('Опубликовать'),
                      ),
                    if (workspace.status != AppStatus.archived)
                      const PopupMenuItem(
                        value: 'archive',
                        child: Text('В архив'),
                      ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text(
                        'Удалить навсегда',
                        style: TextStyle(color: Colors.red),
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

class _WorkspaceStatusBadge extends StatelessWidget {
  const _WorkspaceStatusBadge({required this.status});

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
          Icon(icon, size: 14, color: color),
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

class _SyncStatusIcon extends StatelessWidget {
  const _SyncStatusIcon({required this.isSynced});

  final bool isSynced;

  @override
  Widget build(BuildContext context) {
    if (isSynced) {
      return SvgPicture.asset(
        'assets/svg/upload_sync.svg',
        width: 20,
        height: 20,
        colorFilter: ColorFilter.mode(
          Colors.green.withValues(alpha: 0.75),
          BlendMode.srcIn,
        ),
      );
    }

    return SvgPicture.asset(
      'assets/svg/upload_unsync.svg',
      width: 20,
      height: 20,
      colorFilter: ColorFilter.mode(
        AppColors.sunsetOrange.withValues(alpha: 0.85),
        BlendMode.srcIn,
      ),
    );
  }
}

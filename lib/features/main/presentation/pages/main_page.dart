import 'package:diplo_docs/features/main/presentation/bloc/main_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/state/pinned_documents_cubit.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/utils/app_status.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../bloc/main_bloc.dart';
import '../bloc/main_state.dart';
import '../widgets/workspace_card.dart';
import '../widgets/create_workspace_sheet.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  void _showCreateWorkspaceSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => const CreateWorkspaceSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Diplo Docs'),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: SvgPicture.asset(
                AppIcons.menu,
                colorFilter: ColorFilter.mode(
                  Theme.of(context).colorScheme.onSurface,
                  BlendMode.srcIn,
                ),
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
      ),
      drawer: Drawer(
        backgroundColor: Theme.of(context).colorScheme.surface,
        child: SafeArea(
          child: Column(
            children: [
              BlocBuilder<MainBloc, MainState>(
                buildWhen: (previous, current) =>
                    previous.profileResult != current.profileResult,
                builder: (context, state) {
                  return _DrawerProfileHeader(state: state);
                },
              ),
              const Divider(height: 1),
              BlocBuilder<ThemeCubit, ThemeMode>(
                builder: (context, themeMode) {
                  final isDark = themeMode == ThemeMode.dark;
                  return SwitchListTile(
                    value: isDark,
                    onChanged: (value) =>
                        context.read<ThemeCubit>().setDarkMode(value),
                    secondary: Icon(
                      isDark ? Icons.dark_mode : Icons.light_mode,
                      color: AppColors.sunsetOrange,
                    ),
                    title: Text(isDark ? 'Тёмная тема' : 'Светлая тема'),
                    activeColor: AppColors.sunsetOrange,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  );
                },
              ),
              const Divider(height: 1),
              const _DrawerPinnedDocumentsSection(),
              const Divider(height: 1),
              const Spacer(),
              const Divider(),
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                horizontalTitleGap: 8,
                minLeadingWidth: 24,
                leading: SvgPicture.asset(
                  AppIcons.logout,
                  width: 18,
                  height: 18,
                  colorFilter: const ColorFilter.mode(
                    AppColors.sunsetRed,
                    BlendMode.srcIn,
                  ),
                ),
                title: const Text(
                  'Выйти',
                  style: TextStyle(
                    color: AppColors.sunsetRed,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: [
                          const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: AppColors.sunsetOrange,
                              strokeWidth: 2,
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Text('Выход из аккаунта...'),
                        ],
                      ),
                      backgroundColor: Theme.of(context).colorScheme.surface,
                      duration: const Duration(seconds: 5), // Уверенно перекроет время вызова, закроем вручную
                    ),
                  );
                  context.read<AuthBloc>().add(
                    LogoutEvent(onComplete: () {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        context.go('/');
                      }
                    }),
                  );
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
      body: Stack(
        children: [
          const Positioned.fill(child: _MainDecorBackground()),
          BlocBuilder<MainBloc, MainState>(
            builder: (context, state) {
              final displayName = state.profileResult.whenOrNull(
                data: (profile) => profile.fullName,
              );
              final firstName = (displayName == null || displayName.trim().isEmpty)
                  ? 'Коллега'
                  : displayName.trim().split(' ').first;

              return state.workspacesResult.when(
                init: () => const SizedBox(),
                loading: () => Column(
                  children: [
                    _MainHeroCard(
                      firstName: firstName,
                      workspacesCount: 0,
                      documentsCount: state.documentsCount,
                      onCreatePressed: () => _showCreateWorkspaceSheet(context),
                    ),
                    const Expanded(
                      child: Center(
                        child: CircularProgressIndicator(color: AppColors.sunsetRed),
                      ),
                    ),
                  ],
                ),
                error: (msg) => Center(
                  child: Text(
                    'Ошибка: $msg',
                    style: TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                ),
                data: (workspaces) {
                  final publishedCount = workspaces
                      .where((workspace) => workspace.status == AppStatus.published)
                      .length;

                  final content = workspaces.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.folder_open,
                                size: 64,
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant
                                    .withValues(alpha: 0.6),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'У вас пока нет рабочих пространств.\nСоздайте первое!',
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                                      fontSize: 16,
                                    ),
                              ),
                            ],
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          itemCount: workspaces.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            return WorkspaceCard(
                              workspace: workspaces[index],
                              onTap: () {
                                context.go('/main/workspace/${workspaces[index].id}');
                              },
                              onDelete: () {
                                context.read<MainBloc>().add(
                                  DeleteWorkspaceEvent(workspaces[index].id),
                                );
                              },
                              onArchive: () {
                                context.read<MainBloc>().add(
                                  UpdateWorkspaceStatusEvent(
                                    workspaces[index].id,
                                    'archived',
                                  ),
                                );
                              },
                              onPublish: () {
                                context.read<MainBloc>().add(
                                  UpdateWorkspaceStatusEvent(
                                    workspaces[index].id,
                                    'published',
                                  ),
                                );
                              },
                            );
                          },
                        );

                  return Column(
                    children: [
                      _MainHeroCard(
                        firstName: firstName,
                        workspacesCount: workspaces.length,
                        documentsCount: state.documentsCount,
                        publishedCount: publishedCount,
                        onCreatePressed: () => _showCreateWorkspaceSheet(context),
                      ),
                      Expanded(child: content),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.sunsetOrange,
        foregroundColor: Colors.white,
        onPressed: () {
          _showCreateWorkspaceSheet(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _DrawerProfileHeader extends StatelessWidget {
  const _DrawerProfileHeader({required this.state});

  final MainState state;

  @override
  Widget build(BuildContext context) {
    return state.profileResult.when(
      init: () => const SizedBox.shrink(),
      loading: () => const _ProfileHeaderContent(
        fullName: 'Загрузка профиля...',
        email: '',
      ),
      error: (_) => const _ProfileHeaderContent(
        fullName: 'Пользователь',
        email: '',
      ),
      data: (profile) => _ProfileHeaderContent(
        fullName: profile.fullName,
        email: profile.email,
      ),
    );
  }
}

class _ProfileHeaderContent extends StatelessWidget {
  const _ProfileHeaderContent({
    required this.fullName,
    required this.email,
  });

  final String fullName;
  final String email;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: AppColors.sunsetOrange.withValues(alpha: 0.2),
            child: SvgPicture.asset(
              'assets/svg/people.svg',
              width: 22,
              height: 22,
              colorFilter: const ColorFilter.mode(
                AppColors.sunsetOrange,
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fullName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  email.isEmpty ? 'Email не указан' : email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MainHeroCard extends StatelessWidget {
  const _MainHeroCard({
    required this.firstName,
    required this.workspacesCount,
    required this.documentsCount,
    required this.onCreatePressed,
    this.publishedCount = 0,
  });

  final String firstName;
  final int workspacesCount;
  final int documentsCount;
  final int publishedCount;
  final VoidCallback onCreatePressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colorScheme.onSurface.withValues(alpha: 0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Привет, $firstName!',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            'Продолжайте работу над вашими материалами.',
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _MainMetricTile(
                  label: 'Рабочие пространства',
                  value: workspacesCount.toString(),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MainMetricTile(
                  label: 'Документы',
                  value: documentsCount.toString(),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MainMetricTile(
                  label: 'Опубликовано',
                  value: publishedCount.toString(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onCreatePressed,
              icon: const Icon(Icons.add),
              label: const Text('Создать'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.sunsetOrange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MainMetricTile extends StatelessWidget {
  const _MainMetricTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: colorScheme.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _MainDecorBackground extends StatelessWidget {
  const _MainDecorBackground();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isDark
                      ? [
                          AppColors.sunsetRed.withValues(alpha: 0.06),
                          Colors.transparent,
                          AppColors.sunsetOrange.withValues(alpha: 0.05),
                        ]
                      : [
                          AppColors.sunsetOrange.withValues(alpha: 0.11),
                          Colors.transparent,
                          AppColors.sunsetRed.withValues(alpha: 0.09),
                        ],
                ),
              ),
            ),
          ),
          Positioned(
            top: -90,
            right: -40,
            child: _MainBackgroundBlob(
              width: 320,
              height: 320,
              color: AppColors.sunsetOrange.withValues(
                alpha: isDark ? 0.15 : 0.18,
              ),
            ),
          ),
          Positioned(
            top: 180,
            left: -120,
            child: _MainBackgroundBlob(
              width: 300,
              height: 300,
              color: AppColors.sunsetRed.withValues(
                alpha: isDark ? 0.12 : 0.14,
              ),
            ),
          ),
          Positioned(
            bottom: -130,
            right: -90,
            child: _MainBackgroundBlob(
              width: 290,
              height: 290,
              color: AppColors.sunsetYellow.withValues(
                alpha: isDark ? 0.09 : 0.11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MainBackgroundBlob extends StatelessWidget {
  const _MainBackgroundBlob({
    required this.width,
    required this.height,
    required this.color,
  });

  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width),
        gradient: RadialGradient(
          colors: [
            color,
            color.withValues(alpha: color.a * 0.45),
            color.withValues(alpha: 0),
          ],
        ),
      ),
    );
  }
}

class _DrawerPinnedDocumentsSection extends StatelessWidget {
  const _DrawerPinnedDocumentsSection();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return BlocBuilder<PinnedDocumentsCubit, List<PinnedDocumentItem>>(
      builder: (context, pinnedDocs) {
        if (pinnedDocs.isEmpty) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            child: Row(
              children: [
                Icon(
                  Icons.push_pin_outlined,
                  size: 16,
                  color: colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Закреплённые документы появятся здесь',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Text(
                  'Закреплённые документы',
                  style: textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              ...pinnedDocs.take(4).map((doc) {
                return ListTile(
                  dense: true,
                  visualDensity: VisualDensity.compact,
                  leading: Icon(
                    Icons.description_outlined,
                    color: AppColors.sunsetOrange,
                    size: 20,
                  ),
                  title: Text(
                    doc.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium,
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.push_pin, size: 18),
                    color: colorScheme.onSurfaceVariant,
                    tooltip: 'Открепить',
                    onPressed: () {
                      context.read<PinnedDocumentsCubit>().unpin(doc.documentId);
                    },
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                    context.go(
                      '/main/workspace/${doc.workspaceId}/document/${doc.documentId}',
                    );
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/workspace_members_bloc.dart';
import '../bloc/workspace_members_event.dart';
import '../bloc/workspace_members_state.dart';
import '../../../../core/theme/app_colors.dart';

class WorkspaceMembersSheet extends StatefulWidget {
  const WorkspaceMembersSheet({super.key});

  @override
  State<WorkspaceMembersSheet> createState() => _WorkspaceMembersSheetState();
}

class _WorkspaceMembersSheetState extends State<WorkspaceMembersSheet> {
  final TextEditingController _emailController = TextEditingController();
  String _selectedRole = 'editor';

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16, right: 16, top: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Управление доступом',
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: TextField(
                  controller: _emailController,
                  style: TextStyle(color: colorScheme.onSurface),
                  decoration: InputDecoration(
                    hintText: 'Email коллеги',
                    hintStyle: TextStyle(color: colorScheme.onSurfaceVariant),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: DropdownButtonFormField<String>(
                  value: _selectedRole,
                  dropdownColor: colorScheme.surface,
                  style: TextStyle(color: colorScheme.onSurface),
                  items: const [
                    DropdownMenuItem(value: 'viewer', child: Text('Viewer')),
                    DropdownMenuItem(value: 'editor', child: Text('Editor')),
                    DropdownMenuItem(value: 'admin', child: Text('Admin')),
                  ],
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedRole = val);
                  },
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send, color: AppColors.sunsetOrange),
                onPressed: () {
                  final email = _emailController.text.trim();
                  if (email.isNotEmpty) {
                    context.read<WorkspaceMembersBloc>().add(InviteMemberEvent(email, _selectedRole));
                    _emailController.clear();
                  }
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          BlocBuilder<WorkspaceMembersBloc, WorkspaceMembersState>(
            builder: (context, state) {
              return state.membersResult.when(
                init: () => const SizedBox(height: 100),
                loading: () => const SizedBox(height: 100, child: Center(child: CircularProgressIndicator())),
                error: (e) => Text(
                  'Ошибка: $e',
                  style: TextStyle(color: colorScheme.error),
                ),
                data: (members) {
                  if (members.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        'Нет участников',
                        style: TextStyle(color: colorScheme.onSurfaceVariant),
                      ),
                    );
                  }
                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: members.length,
                    itemBuilder: (context, index) {
                      final m = members[index];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(
                          backgroundColor: AppColors.sunsetRed.withValues(alpha: 0.2),
                          child: Icon(Icons.person, color: colorScheme.onSurface),
                        ),
                        title: Text(
                          m.email,
                          style: TextStyle(color: colorScheme.onSurface),
                        ),
                        subtitle: Text(
                          'Роль: ${m.role}',
                          style: TextStyle(color: colorScheme.onSurfaceVariant),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            DropdownButton<String>(
                              value: m.role,
                              underline: const SizedBox(),
                              dropdownColor: colorScheme.surface,
                              style: const TextStyle(color: AppColors.sunsetOrange),
                              items: const [
                                DropdownMenuItem(value: 'viewer', child: Text('Viewer')),
                                DropdownMenuItem(value: 'editor', child: Text('Editor')),
                                DropdownMenuItem(value: 'admin', child: Text('Admin')),
                              ],
                              onChanged: (newRole) {
                                if (newRole != null && newRole != m.role) {
                                  context.read<WorkspaceMembersBloc>().add(UpdateMemberRoleEvent(m.userId, newRole));
                                }
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.remove_circle, color: Colors.redAccent),
                              onPressed: () {
                                context.read<WorkspaceMembersBloc>().add(RemoveMemberEvent(m.userId));
                              },
                            )
                          ],
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

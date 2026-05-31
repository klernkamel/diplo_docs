import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/custom_button.dart';
import '../bloc/main_bloc.dart';
import '../bloc/main_event.dart';
import '../bloc/main_state.dart';

class CreateWorkspaceSheet extends StatefulWidget {
  const CreateWorkspaceSheet({super.key});

  @override
  State<CreateWorkspaceSheet> createState() => _CreateWorkspaceSheetState();
}

class _CreateWorkspaceSheetState extends State<CreateWorkspaceSheet> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MainBloc, MainState>(
      listenWhen: (prev, curr) => prev.actionResult != curr.actionResult,
      listener: (context, state) {
        state.actionResult.maybeWhen(
          error: (err) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err), backgroundColor: Colors.red));
          },
          orElse: () {},
        );
      },
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          top: 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Новое пространство',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            CustomTextField(
              controller: _titleController,
              labelText: 'Название (например, "Учеба")',
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _descController,
              labelText: 'Описание (необязательно)',
            ),
            const SizedBox(height: 24),
            BlocBuilder<MainBloc, MainState>(
              builder: (context, state) {
                final isLoading = state.actionResult.maybeWhen(loading: () => true, orElse: () => false);
                return CustomButton(
                  text: 'Создать',
                  isLoading: isLoading,
                  onPressed: () {
                    if (_titleController.text.trim().isEmpty) return;
                    context.read<MainBloc>().add(
                      CreateWorkspaceEvent(
                        _titleController.text.trim(),
                        description: _descController.text.trim(),
                        onComplete: () => Navigator.pop(context),
                      )
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

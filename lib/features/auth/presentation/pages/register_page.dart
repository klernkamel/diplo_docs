import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/auth_decorated_scaffold.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _nameController = TextEditingController();
  final _surnameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _repeatPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _surnameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _repeatPasswordController.dispose();
    super.dispose();
  }

  void _onRegisterPressed() {
    final name = _nameController.text.trim();
    final surname = _surnameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final repeatPassword = _repeatPasswordController.text.trim();

    if (name.isEmpty ||
        surname.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        repeatPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Заполните все поля',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: AppColors.sunsetOrange,
        ),
      );
      return;
    }

    if (password != repeatPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Пароли не совпадают',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: AppColors.sunsetRed,
        ),
      );
      return;
    }

    context.read<AuthBloc>().add(
      RegisterWithEmailEvent(
        name: name,
        surname: surname,
        email: email,
        password: password,
        onComplete: () {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Регистрация успешна. Добро пожаловать!',
                style: TextStyle(color: Colors.white),
              ),
              backgroundColor: AppColors.sunsetOrange,
            ),
          );
          context.go('/main');
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        state.registerResult.maybeWhen(
          error: (msg) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(msg),
                backgroundColor: AppColors.sunsetRed,
              ),
            );
          },
          orElse: () {},
        );
      },
      child: AuthDecoratedScaffold(
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            final isLoading = state.registerResult.maybeWhen(
              loading: () => true,
              orElse: () => false,
            );

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const BrandDocIcon(),
                const SizedBox(height: 8),
                const Text(
                  'Create account',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Заполните данные для регистрации нового аккаунта.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                CustomTextField(
                  controller: _nameController,
                  labelText: 'Name',
                  prefixIcon: 'assets/svg/people.svg',
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  controller: _surnameController,
                  labelText: 'Surname',
                  prefixIcon: 'assets/svg/people.svg',
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  controller: _emailController,
                  labelText: 'Email',
                  prefixIcon: 'assets/svg/email.svg',
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  controller: _passwordController,
                  labelText: 'Пароль',
                  obscureText: true,
                  prefixIcon: 'assets/svg/lock.svg',
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  controller: _repeatPasswordController,
                  labelText: 'Повторите пароль',
                  obscureText: true,
                  prefixIcon: 'assets/svg/lock.svg',
                ),
                const SizedBox(height: 24),
                CustomButton(
                  text: 'Register',
                  onPressed: isLoading ? () {} : _onRegisterPressed,
                  isLoading: isLoading,
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => context.pop(),
                  child: const Text(
                    'Уже есть аккаунт? Войти',
                    style: TextStyle(
                      color: AppColors.sunsetOrange,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

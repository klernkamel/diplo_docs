import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/gestures.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/auth_decorated_scaffold.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthDecoratedScaffold(child: _AuthForm());
  }
}

class _AuthForm extends StatefulWidget {
  const _AuthForm();

  @override
  State<_AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<_AuthForm> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        state.loginResult.maybeWhen(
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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const BrandDocIcon(),
          const SizedBox(height: 8),
          const Text(
            'Sign in',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Вход в систему. Войдите чтобы начать пользоваться сервисом.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          CustomTextField(
            controller: _emailController,
            labelText: 'Email',
            prefixIcon: 'assets/svg/email.svg',
          ),
          const SizedBox(height: 16),
          CustomTextField(
            controller: _passwordController,
            labelText: 'Пароль',
            obscureText: true,
            prefixIcon: 'assets/svg/lock.svg',
          ),
          const SizedBox(height: 32),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
              children: [
                const TextSpan(text: 'Первый раз пользуетесь сервисом?'),
                TextSpan(
                  text: ' Тогда давайте вас зарегистрируем!',
                  style: const TextStyle(
                    color: AppColors.sunsetOrange,
                    fontWeight: FontWeight.w700,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () => context.push('/register'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              final isEmailLoading = state.loginResult.maybeWhen(
                loading: () => state.activeProvider == AuthProviderType.email,
                orElse: () => false,
              );
              final isGoogleLoading = state.loginResult.maybeWhen(
                loading: () => state.activeProvider == AuthProviderType.google,
                orElse: () => false,
              );
              final isAnyLoading = state.loginResult.maybeWhen(
                loading: () => true,
                orElse: () => false,
              );

              return Column(
                children: [
                  CustomButton(
                    text: 'Continue',
                    isLoading: isEmailLoading,
                    onPressed: () {
                      if (isAnyLoading) return;
                      final email = _emailController.text.trim();
                      final password = _passwordController.text.trim();
                      if (email.isNotEmpty && password.isNotEmpty) {
                        context.read<AuthBloc>().add(
                          LoginWithEmailEvent(
                            email,
                            password,
                            onComplete: () => context.go('/main'),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Заполните email и пароль',
                              style: TextStyle(color: Colors.white),
                            ),
                            backgroundColor: AppColors.sunsetOrange,
                          ),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  NoFillCustomButton(
                    text: 'Continue with Google',
                    prefixIcon: 'assets/svg/google.svg',
                    isLoading: isGoogleLoading,
                    onPressed: () {
                      if (isAnyLoading) return;
                      context.read<AuthBloc>().add(
                        LoginWithGoogleEvent(
                          onComplete: () => context.go('/main'),
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

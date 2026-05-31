import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_colors.dart';

class AuthDecoratedScaffold extends StatelessWidget {
  const AuthDecoratedScaffold({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: _AbstractAuthBackground()),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(12),
                  child: _AuthGlassCard(child: child),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BrandDocIcon extends StatelessWidget {
  const BrandDocIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: SvgPicture.asset(
          'assets/svg/doc.svg',
          width: 32,
          height: 32,
          colorFilter: const ColorFilter.mode(
            AppColors.textPrimaryDark,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}

class _AuthGlassCard extends StatelessWidget {
  const _AuthGlassCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.14)
        : Colors.black.withValues(alpha: 0.10);
    final surface = Theme.of(context).colorScheme.surface.withValues(
      alpha: isDark ? 0.52 : 0.88,
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: borderColor),
            boxShadow: [
              BoxShadow(
                color: AppColors.sunsetRed.withValues(alpha: isDark ? 0.15 : 0.10),
                blurRadius: isDark ? 28 : 20,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _AbstractAuthBackground extends StatelessWidget {
  const _AbstractAuthBackground();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
      ),
      child: Stack(
        children: [
          Positioned(
            top: -120,
            left: -80,
            child: _BackgroundBlob(
              width: 300,
              height: 300,
              color: AppColors.sunsetRed.withValues(alpha: 0.25),
            ),
          ),
          Positioned(
            bottom: -130,
            right: -90,
            child: _BackgroundBlob(
              width: 340,
              height: 340,
              color: AppColors.sunsetOrange.withValues(alpha: 0.22),
            ),
          ),
          Positioned(
            top: 180,
            right: -50,
            child: _BackgroundBlob(
              width: 210,
              height: 210,
              color: AppColors.sunsetYellow.withValues(alpha: 0.18),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackgroundBlob extends StatelessWidget {
  const _BackgroundBlob({
    required this.width,
    required this.height,
    required this.color,
  });

  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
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
      ),
    );
  }
}

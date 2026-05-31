import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String labelText;
  final bool obscureText;
  final String? prefixIcon;
  final TextEditingController? controller;

  const CustomTextField({
    super.key,
    required this.labelText,
    this.obscureText = false,
    this.prefixIcon,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDarkMode = theme.brightness == Brightness.dark;
    final borderColor = isDarkMode
        ? AppColors.borderDark
        : colorScheme.onSurface.withValues(alpha: 0.18);
    final labelColor = isDarkMode
        ? colorScheme.onSurfaceVariant
        : colorScheme.onSurface.withValues(alpha: 0.86);
    final iconColor = isDarkMode
        ? colorScheme.onSurfaceVariant
        : colorScheme.onSurface.withValues(alpha: 0.78);
    final fieldBackground = isDarkMode
        ? colorScheme.surface.withValues(alpha: 0.34)
        : Colors.white.withValues(alpha: 0.68);

    return TextField(
      controller: controller,
      obscureText: obscureText,
      style: TextStyle(color: colorScheme.onSurface),
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: TextStyle(color: labelColor),
        filled: true,
        fillColor: fieldBackground,
        prefixIcon: prefixIcon != null
            ? Padding(
                padding: const EdgeInsets.all(
                  14.0,
                ),
                child: SvgPicture.asset(
                  prefixIcon!,
                  width: 16,
                  height: 16,
                  colorFilter: ColorFilter.mode(
                    iconColor,
                    BlendMode.srcIn,
                  ),
                ),
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.sunsetOrange,
            width: 2,
          ), // Акцент при фокусе
        ),
      ),
    );
  }
}

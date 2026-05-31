import 'package:flutter/material.dart';
import 'app_colors.dart';

abstract class AppTheme {
  static ThemeData get lightTheme {
    final base = ThemeData.light();
    return base.copyWith(
      brightness: Brightness.light,
      primaryColor: AppColors.sunsetRed,
      scaffoldBackgroundColor: AppColors.backgroundLight,
      colorScheme: const ColorScheme.light(
        primary: AppColors.sunsetRed,
        secondary: AppColors.sunsetOrange,
        tertiary: AppColors.sunsetYellow,
        surface: AppColors.surfaceLight,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.sunsetRed,
        foregroundColor:
            AppColors.textPrimaryDark, // Белый текст на красном AppBar
        elevation: 0,
      ),
      textTheme: base.textTheme
          .apply(
            bodyColor: AppColors.textPrimaryLight,
            displayColor: AppColors.textPrimaryLight,
          )
          .copyWith(
            bodyMedium: base.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondaryLight,
            ),
            displayLarge: base.textTheme.displayLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
      dividerColor: AppColors.borderLight,
      // Тут можно настроить стили кнопок, карточек и т.д.
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.sunsetRed,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    final base = ThemeData.dark();
    return base.copyWith(
      brightness: Brightness.dark,
      primaryColor: AppColors.sunsetRed,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.sunsetRed,
        secondary: AppColors.sunsetOrange,
        tertiary: AppColors.sunsetYellow,
        surface: AppColors.surfaceDark,
        onPrimary: AppColors.textPrimaryDark,
        onSecondary: AppColors.textPrimaryDark,
        onTertiary: AppColors.textPrimaryDark,
        onSurface: AppColors.textPrimaryDark,
        onSurfaceVariant: AppColors.textPrimaryDark,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surfaceDark,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      textTheme: base.textTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
      dividerColor: AppColors.borderDark,
      inputDecorationTheme: const InputDecorationTheme(
        labelStyle: TextStyle(color: AppColors.textPrimaryDark),
        hintStyle: TextStyle(color: AppColors.textPrimaryDark),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.sunsetOrange, // В темной теме можно сделать акцент на оранжевом
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
      ),
    );
  }
}

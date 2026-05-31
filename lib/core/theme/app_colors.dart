import 'package:flutter/material.dart';

abstract class AppColors {
  // === Цвета из твоего изображения (Sunset Theme) ===
  static const Color sunsetRed = Color(0xFFEA6113);
  static const Color sunsetOrange = Color(0xFFF88F22);
  static const Color sunsetYellow = Color(0xFFFBB931);
  static const Color sunsetPeach = Color(0xFFFFE3B3);

  // === Дополнительные цвета для Светлой темы ===
  static const Color backgroundLight = Color(0xFFFAFAFA); // Мягкий белый фон
  static const Color surfaceLight = Color(0xFFFFFFFF); // Цвет карточек
  static const Color textPrimaryLight = Color(0xFF1E1E1E); // Основной текст
  static const Color textSecondaryLight = Color(
    0xFF757575,
  ); // Второстепенный текст
  static const Color borderLight = Color(0xFFE0E0E0); // Границы и разделители

  // === Дополнительные цвета для Темной темы ===
  static const Color backgroundDark = Color(0xFF121212); // Основной темный фон
  static const Color surfaceDark = Color(
    0xFF1E1E1E,
  ); // Цвет карточек в темной теме
  static const Color textPrimaryDark = Color.fromARGB(
    255,
    255,
    255,
    255,
  ); // Светлый текст для темного фона
  static const Color textSecondaryDark = Color.fromARGB(
    255,
    255,
    255,
    255,
  ); // Второстепенный текст
  static const Color borderDark = Color(0xFF333333); // Границы для темной темы
}

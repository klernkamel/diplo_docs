import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._prefs) : super(_loadInitialMode(_prefs));

  static const _themeModeKey = 'theme_mode';
  final SharedPreferences _prefs;

  static ThemeMode _loadInitialMode(SharedPreferences prefs) {
    final raw = prefs.getString(_themeModeKey);
    switch (raw) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.dark;
    }
  }

  Future<void> setDarkMode(bool isDark) async {
    final mode = isDark ? ThemeMode.dark : ThemeMode.light;
    emit(mode);
    await _prefs.setString(_themeModeKey, isDark ? 'dark' : 'light');
  }
}

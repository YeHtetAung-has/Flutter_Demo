import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode themeMode = ThemeMode.system;

  ThemeMode get getThemeMode => themeMode;

  void setTheme(ThemeMode mode) {
    themeMode = mode;
    notifyListeners();
  }

  bool get isDark {
    return themeMode == ThemeMode.dark;
  }
}

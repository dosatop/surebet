import 'package:flutter/material.dart';
import 'package:surebet/theme/dark_theme.dart';
import 'package:surebet/theme/light_theme.dart';

class ThemeProvider extends ChangeNotifier {

  ThemeData _themeData = darkMode;

  ThemeData get themeData => _themeData;

  bool get isDarkMode => _themeData == darkMode;

  // Remove these unnecessary and incorrect getters:
  // ThemeData get darkMode => null;
  // Object get lightMode => null;

  set themeData(ThemeData themeData) {
    _themeData = themeData;
    notifyListeners();
  }

  void toggleTheme() {
    if (_themeData == lightMode) {
      themeData = darkMode;
    } else {
      themeData = lightMode;
    }
  }
}

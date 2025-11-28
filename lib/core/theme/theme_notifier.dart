import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeNotifier extends ChangeNotifier {
  final SharedPreferences sharedPreferences;
  ThemeNotifier({required this.sharedPreferences});

  bool _isLight = false;
  bool get isLight => _isLight;

  void switchTheme() async {
    _isLight = !isLight;
    await sharedPreferences.setBool('isLight', _isLight);
    notifyListeners();
  }

  void setThemeValueFromLocal() {
    _isLight = sharedPreferences.getBool('isLight') ?? _isLight;
  }
}

import 'package:flutter/material.dart';
import 'AppThemePreference.dart';

class ModelTheme extends ChangeNotifier {
  late bool _isDark;
  late AppThemePreferences _preferences;

  bool get isDark => _isDark;
  late String _defaultTheme;

  String get defaultTheme => _defaultTheme;

  ModelTheme() {
    _isDark = false;
    _defaultTheme = 'Theme';
    _preferences = AppThemePreferences();
    getPreferences();
  }

//Switching the themes
  set isDark(bool value) {
    _isDark = value;
    _preferences.setTheme(value);
    notifyListeners();
  }

  set isDefaultThemeSelected(String value) {
    _defaultTheme = value;
    _preferences.setDefaultTheme(value);
    notifyListeners();
  }

  getPreferences() async {
    _isDark = await _preferences.getTheme();
    _defaultTheme = await _preferences.getDefaultTheme();
    notifyListeners();
  }

  ThemeMode setDefaultThemeBySystem() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final window = WidgetsBinding.instance.window;
      // This callback is called every time the brightness changes.
      window.onPlatformBrightnessChanged = () {
        var brightness = window.platformBrightness;
        _isDark = (brightness == Brightness.dark);
        notifyListeners();
      };


    });
    return ThemeMode.system;
  }
}

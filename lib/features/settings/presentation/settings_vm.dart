import 'package:flutter/material.dart';
import 'package:learning/core/core.dart';

class SettingsVm extends ChangeNotifier {
  SettingsVm(this._prefs, this._logger);

  final AppPreferences _prefs;
  final AppLogger _logger;

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  Future<void> load() async {
    final index = _prefs.getThemeModeIndex();
    if (index != null) {
      _themeMode = ThemeMode.values.elementAt(index.clamp(0, ThemeMode.values.length - 1));
    }
    _logger.info('settings_loaded', {'theme': _themeMode.toString()});
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _prefs.setThemeModeIndex(mode.index);
    _logger.info('settings_theme_changed', {'theme': mode.toString()});
  }
}


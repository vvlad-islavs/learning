import 'package:learning/core/core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  AppPreferences(this._logger);

  final AppLogger _logger;
  SharedPreferences? _prefs;

  static const _keyThemeMode = 'settings.themeMode';
  static const _keySeeded = 'seed.seeded';

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _logger.info('prefs_init');
  }

  int? getThemeModeIndex() => _prefs?.getInt(_keyThemeMode);

  Future<void> setThemeModeIndex(int index) async {
    await _prefs?.setInt(_keyThemeMode, index);
    _logger.info('prefs_set_theme', {'index': index});
  }

  bool getSeeded() => _prefs?.getBool(_keySeeded) ?? false;

  Future<void> setSeeded(bool seeded) async {
    await _prefs?.setBool(_keySeeded, seeded);
    _logger.info('prefs_set_seeded', {'seeded': seeded});
  }
}


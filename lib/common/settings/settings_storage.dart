import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  SettingsStorage(this._prefs);
  final SharedPreferencesWithCache _prefs;
  static const themeKey = 'settings.dark';
  static const localeKey = 'settings.locale';
  static Future<SettingsStorage> open() async => SettingsStorage(
    await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: {themeKey, localeKey},
      ),
    ),
  );
  ThemeMode get theme =>
      _prefs.getBool(themeKey) == true ? ThemeMode.dark : ThemeMode.light;
  Locale? get locale => switch (_prefs.getString(localeKey)) {
    'ru' => const Locale('ru'),
    'en' => const Locale('en'),
    _ => null,
  };
  Future<void> saveTheme(ThemeMode mode) =>
      _prefs.setBool(themeKey, mode == ThemeMode.dark);
  Future<void> saveLocale(Locale locale) =>
      _prefs.setString(localeKey, locale.languageCode);
}

class LocaleCubit extends Cubit<Locale?> {
  LocaleCubit(this.storage) : super(storage.locale);
  final SettingsStorage storage;
  Future<void> select(Locale value) async {
    emit(value);
    await storage.saveLocale(value);
  }
}

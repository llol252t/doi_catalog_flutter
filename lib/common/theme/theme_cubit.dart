import '../settings/settings_storage.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this.storage) : super(storage.theme);
  final SettingsStorage storage;

  Future<void> toggle() async {
    emit(state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light);
    await storage.saveTheme(state);
  }
}

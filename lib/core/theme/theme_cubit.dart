import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../constants/storage_keys.dart';
import '../storage/local_storage_service.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final LocalStorageService _storage;

  ThemeCubit(this._storage) : super(_loadInitialTheme(_storage));

  static ThemeMode _loadInitialTheme(LocalStorageService storage) {
    final saved = storage.getString(StorageKeys.themeMode);
    if (saved == 'dark') return ThemeMode.dark;
    return ThemeMode.light;
  }

  bool get isDark => state == ThemeMode.dark;

  Future<void> toggleTheme() async {
    final next = isDark ? ThemeMode.light : ThemeMode.dark;
    await _storage.setString(
      StorageKeys.themeMode,
      next == ThemeMode.dark ? 'dark' : 'light',
    );
    emit(next);
  }
}

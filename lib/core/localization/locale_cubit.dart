import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../constants/storage_keys.dart';
import '../storage/local_storage_service.dart';

class LocaleCubit extends Cubit<Locale> {
  final LocalStorageService _storage;

  LocaleCubit(this._storage) : super(_loadInitialLocale(_storage));

  static Locale _loadInitialLocale(LocalStorageService storage) {
    final code = storage.getString(StorageKeys.localeCode);
    if (code == 'ar') return const Locale('ar');
    return const Locale('en');
  }

  Future<void> setLocale(Locale locale) async {
    await _storage.setString(StorageKeys.localeCode, locale.languageCode);
    emit(locale);
  }
}

import 'dart:convert';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/storage/local_storage_service.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> saveSession(UserModel user);
  UserModel? getCachedUser();
  Future<void> clearSession();
  Future<void> saveRegisteredUser(UserModel user, String password);
  UserModel? findRegisteredUser(String usernameOrEmail, String password);
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final LocalStorageService _storage;

  const AuthLocalDataSourceImpl(this._storage);

  @override
  Future<void> saveSession(UserModel user) async {
    await _storage.setString(StorageKeys.accessToken, user.accessToken);
    await _storage.setInt(StorageKeys.userId, user.id);
    await _storage.setString(StorageKeys.userData, jsonEncode(user.toJson()));
  }

  @override
  UserModel? getCachedUser() {
    final raw = _storage.getString(StorageKeys.userData);
    if (raw == null || raw.isEmpty) return null;
    try {
      return UserModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> clearSession() async {
    await _storage.remove(StorageKeys.accessToken);
    await _storage.remove(StorageKeys.userId);
    await _storage.remove(StorageKeys.userData);
  }

  @override
  Future<void> saveRegisteredUser(UserModel user, String password) async {
    final raw = _storage.getString(StorageKeys.registeredUsers);
    final List<dynamic> list = raw != null ? jsonDecode(raw) as List<dynamic> : [];
    list.removeWhere(
      (item) =>
          item['email'] == user.email || item['username'] == user.username,
    );
    list.add({
      'user': user.toJson(),
      'password': password,
    });
    await _storage.setString(StorageKeys.registeredUsers, jsonEncode(list));
  }

  @override
  UserModel? findRegisteredUser(String usernameOrEmail, String password) {
    final raw = _storage.getString(StorageKeys.registeredUsers);
    if (raw == null || raw.isEmpty) return null;
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      for (final entry in list) {
        final map = entry as Map<String, dynamic>;
        final userMap = map['user'] as Map<String, dynamic>;
        final matchesIdentity = userMap['email'] == usernameOrEmail ||
            userMap['username'] == usernameOrEmail;
        if (matchesIdentity && map['password'] == password) {
          return UserModel.fromJson(userMap);
        }
      }
    } catch (_) {
      return null;
    }
    return null;
  }
}

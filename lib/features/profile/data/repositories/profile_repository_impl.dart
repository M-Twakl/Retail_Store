import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/storage/local_storage_service.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../auth/domain/entities/user_entity.dart';

abstract class ProfileRepository {
  Future<UserEntity?> loadProfile();
  Future<UserEntity> updateProfile({
    required UserEntity current,
    required String firstName,
    required String lastName,
    required String email,
  });
  bool getNotificationsEnabled();
  Future<void> setNotificationsEnabled(bool enabled);
}

class ProfileRepositoryImpl implements ProfileRepository {
  final Dio _dio;
  final LocalStorageService _storage;

  const ProfileRepositoryImpl({
    required this._dio,
    required this._storage,
  });

  @override
  Future<UserEntity?> loadProfile() async {
    final cached = _getCachedUser();
    final token = _storage.getString(StorageKeys.accessToken) ?? '';
    if (token.isEmpty || token.startsWith('local_token_')) {
      return cached;
    }
    try {
      final response = await _dio.get(ApiConstants.meEndpoint);
      final data = response.data as Map<String, dynamic>;
      final updated = UserModel.fromJson({
        ...data,
        'accessToken': token,
      });
      await _storage.setString(
        StorageKeys.userData,
        jsonEncode(updated.toJson()),
      );
      return updated;
    } catch (_) {
      return cached;
    }
  }

  @override
  Future<UserEntity> updateProfile({
    required UserEntity current,
    required String firstName,
    required String lastName,
    required String email,
  }) async {
    final updated = UserModel(
      id: current.id,
      username: current.username,
      email: email.trim(),
      firstName: firstName.trim(),
      lastName: lastName.trim(),
      image: current.image,
      accessToken: current.accessToken,
    );
    try {
      if (current.id > 0 && !current.accessToken.startsWith('local_token_')) {
        await _dio.put(
          ApiConstants.updateUserEndpoint(current.id),
          data: {
            'firstName': updated.firstName,
            'lastName': updated.lastName,
            'email': updated.email,
          },
        );
      }
    } catch (_) {
      // DummyJSON simulates PUT; always persist updated profile locally.
    }
    await _storage.setString(
      StorageKeys.userData,
      jsonEncode(updated.toJson()),
    );
    return updated;
  }

  @override
  bool getNotificationsEnabled() =>
      _storage.getBool(StorageKeys.notificationsEnabled) ?? true;

  @override
  Future<void> setNotificationsEnabled(bool enabled) async {
    await _storage.setBool(StorageKeys.notificationsEnabled, enabled);
  }

  UserModel? _getCachedUser() {
    final raw = _storage.getString(StorageKeys.userData);
    if (raw == null || raw.isEmpty) return null;
    try {
      return UserModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }
}

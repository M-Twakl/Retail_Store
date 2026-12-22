import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({
    required String username,
    required String password,
  });

  Future<UserModel> signUp({
    required String username,
    required String email,
    required String password,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;

  const AuthRemoteDataSourceImpl(this._dio);

  @override
  Future<UserModel> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.loginEndpoint,
        data: {
          'username': username,
          'password': password,
          'expiresInMins': 60,
        },
      );
      return UserModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw AuthException(message: DioClient.extractErrorMessage(e));
    }
  }

  @override
  Future<UserModel> signUp({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.addUserEndpoint,
        data: {
          'firstName': username,
          'lastName': '',
          'username': username,
          'email': email,
          'password': password,
        },
      );
      final data = response.data as Map<String, dynamic>;
      return UserModel(
        id: (data['id'] as num?)?.toInt() ?? DateTime.now().millisecondsSinceEpoch,
        username: (data['username'] as String?) ?? username,
        email: (data['email'] as String?) ?? email,
        firstName: (data['firstName'] as String?) ?? username,
        lastName: (data['lastName'] as String?) ?? '',
        image: (data['image'] as String?) ?? '',
        accessToken: 'local_token_${DateTime.now().millisecondsSinceEpoch}',
      );
    } on DioException catch (e) {
      throw AuthException(message: DioClient.extractErrorMessage(e));
    }
  }
}

import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../constants/storage_keys.dart';
import '../storage/local_storage_service.dart';

class DioClient {
  final Dio dummyJsonDio;
  final Dio mealDbDio;

  DioClient(LocalStorageService storage)
      : dummyJsonDio = _createDio(
          baseUrl: ApiConstants.dummyJsonBaseUrl,
          storage: storage,
          attachAuth: true,
        ),
        mealDbDio = _createDio(
          baseUrl: ApiConstants.mealDbBaseUrl,
          storage: storage,
          attachAuth: false,
        );

  static Dio _createDio({
    required String baseUrl,
    required LocalStorageService storage,
    required bool attachAuth,
  }) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    if (attachAuth) {
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            final token = storage.getString(StorageKeys.accessToken);
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }
            handler.next(options);
          },
        ),
      );
    }

    return dio;
  }

  static String extractErrorMessage(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionError) {
      return 'Connection error. Please check your internet connection.';
    }
    final data = e.response?.data;
    if (data is Map<String, dynamic> && data['message'] is String) {
      return data['message'] as String;
    }
    return e.message ?? 'An unexpected network error occurred.';
  }
}

import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../models/catalog_models.dart';

abstract class CatalogRemoteDataSource {
  Future<List<CategoryModel>> getCategories();
  Future<List<ProductModel>> getProductsByCategory(String category);
  Future<List<ProductModel>> searchProducts(String query);
  Future<ProductModel> getProductDetails(String id);
}

class CatalogRemoteDataSourceImpl implements CatalogRemoteDataSource {
  final Dio _dio;

  const CatalogRemoteDataSourceImpl(this._dio);

  @override
  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await _dio.get(ApiConstants.categoriesEndpoint);
      final data = response.data as Map<String, dynamic>;
      final list = (data['categories'] as List<dynamic>?) ?? [];
      return list
          .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException(message: DioClient.extractErrorMessage(e));
    }
  }

  @override
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    try {
      final response = await _dio.get(
        ApiConstants.filterEndpoint,
        queryParameters: {'c': category},
      );
      final data = response.data as Map<String, dynamic>;
      final list = (data['meals'] as List<dynamic>?) ?? [];
      return list
          .map(
            (e) => ProductModel.fromMealJson(
              e as Map<String, dynamic>,
              fallbackCategory: category,
            ),
          )
          .toList();
    } on DioException catch (e) {
      throw ServerException(message: DioClient.extractErrorMessage(e));
    }
  }

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      final response = await _dio.get(
        ApiConstants.searchEndpoint,
        queryParameters: {'s': query},
      );
      final data = response.data as Map<String, dynamic>;
      final list = (data['meals'] as List<dynamic>?) ?? [];
      return list
          .map((e) => ProductModel.fromMealJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException(message: DioClient.extractErrorMessage(e));
    }
  }

  @override
  Future<ProductModel> getProductDetails(String id) async {
    try {
      final response = await _dio.get(
        ApiConstants.lookupEndpoint,
        queryParameters: {'i': id},
      );
      final data = response.data as Map<String, dynamic>;
      final list = (data['meals'] as List<dynamic>?) ?? [];
      if (list.isEmpty) {
        throw const ServerException(message: 'Product not found');
      }
      return ProductModel.fromMealJson(list.first as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ServerException(message: DioClient.extractErrorMessage(e));
    }
  }
}

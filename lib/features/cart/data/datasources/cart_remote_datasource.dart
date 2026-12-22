import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../domain/entities/cart_item_entity.dart';

abstract class CartRemoteDataSource {
  Future<void> syncCart({
    required int userId,
    required List<CartItemEntity> items,
  });
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final Dio _dio;

  const CartRemoteDataSourceImpl(this._dio);

  @override
  Future<void> syncCart({
    required int userId,
    required List<CartItemEntity> items,
  }) async {
    if (userId <= 0 || items.isEmpty) return;
    try {
      await _dio.post(
        ApiConstants.addCartEndpoint,
        data: {
          'userId': userId,
          'products': items
              .map(
                (item) => {
                  'id': (int.tryParse(item.product.id) ?? 1) % 100 + 1,
                  'quantity': item.quantity,
                },
              )
              .toList(),
        },
      );
    } catch (_) {
      // DummyJSON cart sync is best-effort; local persistence is the source of truth.
    }
  }
}

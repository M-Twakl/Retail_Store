import '../entities/cart_item_entity.dart';

abstract class CartRepository {
  List<CartItemEntity> getCart();
  Future<void> saveCart(List<CartItemEntity> items);
  Future<void> syncCartToRemote({
    required int userId,
    required List<CartItemEntity> items,
  });
}

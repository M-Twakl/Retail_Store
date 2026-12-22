import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../catalog/domain/entities/product_entity.dart';
import '../../domain/entities/cart_item_entity.dart';
import '../../domain/repositories/cart_repository.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepository _repository;

  CartCubit(this._repository)
      : super(CartState(items: _repository.getCart()));

  Future<void> addItem(
    ProductEntity product, {
    int quantity = 1,
    int userId = 0,
  }) async {
    final current = List<CartItemEntity>.from(state.items);
    final index = current.indexWhere((e) => e.product.id == product.id);
    if (index >= 0) {
      current[index] = current[index].copyWith(
        quantity: current[index].quantity + quantity,
      );
    } else {
      current.add(CartItemEntity(product: product, quantity: quantity));
    }
    emit(CartState(items: current));
    await _repository.saveCart(current);
    await _repository.syncCartToRemote(userId: userId, items: current);
  }

  Future<void> updateQuantity(String productId, int quantity) async {
    final current = List<CartItemEntity>.from(state.items);
    if (quantity <= 0) {
      current.removeWhere((e) => e.product.id == productId);
    } else {
      final index = current.indexWhere((e) => e.product.id == productId);
      if (index >= 0) {
        current[index] = current[index].copyWith(quantity: quantity);
      }
    }
    emit(CartState(items: current));
    await _repository.saveCart(current);
  }

  Future<void> removeItem(String productId) async {
    final current =
        state.items.where((e) => e.product.id != productId).toList();
    emit(CartState(items: current));
    await _repository.saveCart(current);
  }

  Future<void> clearCart() async {
    emit(const CartState(items: []));
    await _repository.saveCart(const []);
  }
}

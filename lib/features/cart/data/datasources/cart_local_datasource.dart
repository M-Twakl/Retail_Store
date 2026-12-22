import 'dart:convert';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/storage/local_storage_service.dart';
import '../models/cart_item_model.dart';

abstract class CartLocalDataSource {
  List<CartItemModel> getCart();
  Future<void> saveCart(List<CartItemModel> items);
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final LocalStorageService _storage;

  const CartLocalDataSourceImpl(this._storage);

  @override
  List<CartItemModel> getCart() {
    final raw = _storage.getString(StorageKeys.cartItems);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => CartItemModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<void> saveCart(List<CartItemModel> items) async {
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    await _storage.setString(StorageKeys.cartItems, encoded);
  }
}

import '../../domain/entities/cart_item_entity.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_local_datasource.dart';
import '../datasources/cart_remote_datasource.dart';
import '../models/cart_item_model.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource _local;
  final CartRemoteDataSource _remote;

  const CartRepositoryImpl({
    required CartLocalDataSource local,
    required CartRemoteDataSource remote,
  })  : _local = local,
        _remote = remote;

  @override
  List<CartItemEntity> getCart() => _local.getCart();

  @override
  Future<void> saveCart(List<CartItemEntity> items) {
    return _local.saveCart(items.map(CartItemModel.fromEntity).toList());
  }

  @override
  Future<void> syncCartToRemote({
    required int userId,
    required List<CartItemEntity> items,
  }) {
    return _remote.syncCart(userId: userId, items: items);
  }
}

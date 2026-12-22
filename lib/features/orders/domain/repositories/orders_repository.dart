import '../entities/order_entity.dart';

abstract class OrdersRepository {
  List<OrderEntity> getOrders();
  Future<void> saveOrders(List<OrderEntity> orders);
}

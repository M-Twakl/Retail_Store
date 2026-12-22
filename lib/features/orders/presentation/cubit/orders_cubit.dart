import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/repositories/orders_repository.dart';
import 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  final OrdersRepository _repository;

  OrdersCubit(this._repository)
      : super(OrdersState(orders: _repository.getOrders()));

  Future<void> placeOrder({
    required double total,
    required int itemsCount,
  }) async {
    final now = DateTime.now();
    final orderNum = 300 + state.orders.length + 1;
    final newOrder = OrderEntity(
      id: now.millisecondsSinceEpoch.toString(),
      orderNumber: 'Order #$orderNum',
      status: OrderStatus.processing,
      createdAt: now,
      total: total,
      itemsCount: itemsCount,
    );
    final updated = [newOrder, ...state.orders];
    emit(OrdersState(orders: updated));
    await _repository.saveOrders(updated);
  }

  Future<void> updateStatus(String orderId, OrderStatus status) async {
    final updated = state.orders
        .map((o) => o.id == orderId ? o.copyWith(status: status) : o)
        .toList();
    emit(OrdersState(orders: updated));
    await _repository.saveOrders(updated);
  }
}

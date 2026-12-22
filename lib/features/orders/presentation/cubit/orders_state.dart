import 'package:equatable/equatable.dart';
import '../../domain/entities/order_entity.dart';

class OrdersState extends Equatable {
  final List<OrderEntity> orders;

  const OrdersState({this.orders = const []});

  List<OrderEntity> get ongoingOrders =>
      orders.where((o) => o.status == OrderStatus.processing).toList();

  List<OrderEntity> get historyOrders =>
      orders.where((o) => o.status != OrderStatus.processing).toList();

  @override
  List<Object?> get props => [orders];
}

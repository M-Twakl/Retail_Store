import 'package:equatable/equatable.dart';

enum OrderStatus { processing, delivered, cancelled }

class OrderEntity extends Equatable {
  final String id;
  final String orderNumber;
  final OrderStatus status;
  final DateTime createdAt;
  final double total;
  final int itemsCount;

  const OrderEntity({
    required this.id,
    required this.orderNumber,
    required this.status,
    required this.createdAt,
    required this.total,
    required this.itemsCount,
  });

  OrderEntity copyWith({OrderStatus? status}) {
    return OrderEntity(
      id: id,
      orderNumber: orderNumber,
      status: status ?? this.status,
      createdAt: createdAt,
      total: total,
      itemsCount: itemsCount,
    );
  }

  @override
  List<Object?> get props => [
        id,
        orderNumber,
        status,
        createdAt,
        total,
        itemsCount,
      ];
}

import 'dart:convert';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/storage/local_storage_service.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/repositories/orders_repository.dart';

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.id,
    required super.orderNumber,
    required super.status,
    required super.createdAt,
    required super.total,
    required super.itemsCount,
  });

  factory OrderModel.fromEntity(OrderEntity entity) {
    return OrderModel(
      id: entity.id,
      orderNumber: entity.orderNumber,
      status: entity.status,
      createdAt: entity.createdAt,
      total: entity.total,
      itemsCount: entity.itemsCount,
    );
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: (json['id'] as String?) ?? '',
      orderNumber: (json['orderNumber'] as String?) ?? '',
      status: OrderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => OrderStatus.processing,
      ),
      createdAt: DateTime.tryParse((json['createdAt'] as String?) ?? '') ??
          DateTime.now(),
      total: (json['total'] as num?)?.toDouble() ?? 0.0,
      itemsCount: (json['itemsCount'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderNumber': orderNumber,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
      'total': total,
      'itemsCount': itemsCount,
    };
  }
}

class OrdersRepositoryImpl implements OrdersRepository {
  final LocalStorageService _storage;

  const OrdersRepositoryImpl(this._storage);

  @override
  List<OrderEntity> getOrders() {
    final raw = _storage.getString(StorageKeys.orders);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<void> saveOrders(List<OrderEntity> orders) async {
    final encoded = jsonEncode(
      orders.map((e) => OrderModel.fromEntity(e).toJson()).toList(),
    );
    await _storage.setString(StorageKeys.orders, encoded);
  }
}

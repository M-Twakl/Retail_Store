import '../../../catalog/data/models/catalog_models.dart';
import '../../domain/entities/cart_item_entity.dart';

class CartItemModel extends CartItemEntity {
  const CartItemModel({
    required super.product,
    required super.quantity,
  });

  factory CartItemModel.fromEntity(CartItemEntity entity) {
    return CartItemModel(
      product: entity.product,
      quantity: entity.quantity,
    );
  }

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      product: ProductModel.fromMealJson(
        json['product'] as Map<String, dynamic>,
      ),
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    final model = product is ProductModel
        ? product as ProductModel
        : ProductModel(
            id: product.id,
            name: product.name,
            thumbnail: product.thumbnail,
            price: product.price,
            category: product.category,
            area: product.area,
            description: product.description,
          );
    return {
      'product': model.toJson(),
      'quantity': quantity,
    };
  }
}

import '../../../../core/utils/price_helper.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/entities/product_entity.dart';

class CategoryModel extends CategoryEntity {
  const CategoryModel({
    required super.id,
    required super.name,
    required super.thumbnail,
    required super.description,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: (json['idCategory'] as String?) ?? '',
      name: (json['strCategory'] as String?) ?? '',
      thumbnail: (json['strCategoryThumb'] as String?) ?? '',
      description: (json['strCategoryDescription'] as String?) ?? '',
    );
  }
}

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.name,
    required super.thumbnail,
    required super.price,
    super.category,
    super.area,
    super.description,
  });

  factory ProductModel.fromMealJson(
    Map<String, dynamic> json, {
    String fallbackCategory = '',
  }) {
    final id = (json['idMeal'] as String?) ?? '';
    return ProductModel(
      id: id,
      name: (json['strMeal'] as String?) ?? '',
      thumbnail: (json['strMealThumb'] as String?) ?? '',
      price: PriceHelper.priceFromId(id),
      category: (json['strCategory'] as String?) ?? fallbackCategory,
      area: (json['strArea'] as String?) ?? '',
      description: (json['strInstructions'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': thumbnail,
      'strCategory': category,
      'strArea': area,
      'strInstructions': description,
    };
  }
}

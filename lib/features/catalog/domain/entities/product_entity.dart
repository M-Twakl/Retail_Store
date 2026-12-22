import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String id;
  final String name;
  final String thumbnail;
  final double price;
  final String category;
  final String area;
  final String description;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.price,
    this.category = '',
    this.area = '',
    this.description = '',
  });

  @override
  List<Object?> get props => [
        id,
        name,
        thumbnail,
        price,
        category,
        area,
        description,
      ];
}

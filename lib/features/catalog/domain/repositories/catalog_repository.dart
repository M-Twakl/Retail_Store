import '../entities/category_entity.dart';
import '../entities/product_entity.dart';

abstract class CatalogRepository {
  Future<List<CategoryEntity>> getCategories();
  Future<List<ProductEntity>> getProductsByCategory(String category);
  Future<List<ProductEntity>> searchProducts(String query);
  Future<ProductEntity> getProductDetails(String id);
  Set<String> getFavoriteIds();
  Future<Set<String>> toggleFavorite(String productId);
}

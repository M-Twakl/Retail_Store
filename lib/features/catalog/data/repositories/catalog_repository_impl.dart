import '../../domain/entities/category_entity.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../datasources/catalog_local_datasource.dart';
import '../datasources/catalog_remote_datasource.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  final CatalogRemoteDataSource _remote;
  final CatalogLocalDataSource _local;

  const CatalogRepositoryImpl({
    required CatalogRemoteDataSource remote,
    required CatalogLocalDataSource local,
  })  : _remote = remote,
        _local = local;

  @override
  Future<List<CategoryEntity>> getCategories() => _remote.getCategories();

  @override
  Future<List<ProductEntity>> getProductsByCategory(String category) =>
      _remote.getProductsByCategory(category);

  @override
  Future<List<ProductEntity>> searchProducts(String query) =>
      _remote.searchProducts(query);

  @override
  Future<ProductEntity> getProductDetails(String id) =>
      _remote.getProductDetails(id);

  @override
  Set<String> getFavoriteIds() => _local.getFavoriteIds();

  @override
  Future<Set<String>> toggleFavorite(String productId) =>
      _local.toggleFavorite(productId);
}

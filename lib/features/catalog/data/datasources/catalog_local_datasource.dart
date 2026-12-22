import '../../../../core/constants/storage_keys.dart';
import '../../../../core/storage/local_storage_service.dart';

abstract class CatalogLocalDataSource {
  Set<String> getFavoriteIds();
  Future<Set<String>> toggleFavorite(String productId);
}

class CatalogLocalDataSourceImpl implements CatalogLocalDataSource {
  final LocalStorageService _storage;

  const CatalogLocalDataSourceImpl(this._storage);

  @override
  Set<String> getFavoriteIds() {
    final list = _storage.getStringList(StorageKeys.favoriteIds) ?? [];
    return list.toSet();
  }

  @override
  Future<Set<String>> toggleFavorite(String productId) async {
    final current = getFavoriteIds();
    if (current.contains(productId)) {
      current.remove(productId);
    } else {
      current.add(productId);
    }
    await _storage.setStringList(StorageKeys.favoriteIds, current.toList());
    return current;
  }
}

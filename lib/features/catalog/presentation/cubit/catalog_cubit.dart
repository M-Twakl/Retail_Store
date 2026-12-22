import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/catalog_repository.dart';
import 'catalog_state.dart';

class CatalogCubit extends Cubit<CatalogState> {
  final CatalogRepository _repository;

  CatalogCubit(this._repository)
      : super(CatalogState(favoriteIds: _repository.getFavoriteIds()));

  Future<void> loadHomeData() async {
    emit(state.copyWith(isLoadingHome: true, clearError: true));
    try {
      final categories = await _repository.getCategories();
      final popularCategory =
          categories.isNotEmpty ? categories.first.name : 'Seafood';
      final deals = await _repository.getProductsByCategory(popularCategory);
      emit(
        state.copyWith(
          categories: categories,
          popularDeals: deals.take(10).toList(),
          isLoadingHome: false,
        ),
      );
    } on ServerException catch (e) {
      emit(state.copyWith(isLoadingHome: false, errorMessage: e.message));
    } catch (e) {
      emit(state.copyWith(isLoadingHome: false, errorMessage: e.toString()));
    }
  }

  Future<void> loadProductsByCategory(String category) async {
    emit(state.copyWith(isLoadingCategoryProducts: true, clearError: true));
    try {
      final products = await _repository.getProductsByCategory(category);
      emit(
        state.copyWith(
          categoryProducts: products,
          isLoadingCategoryProducts: false,
        ),
      );
    } on ServerException catch (e) {
      emit(
        state.copyWith(
          isLoadingCategoryProducts: false,
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoadingCategoryProducts: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> search(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      emit(state.copyWith(searchQuery: '', searchResults: const []));
      return;
    }
    emit(
      state.copyWith(
        searchQuery: trimmed,
        isLoadingSearch: true,
        clearError: true,
      ),
    );
    try {
      final results = await _repository.searchProducts(trimmed);
      emit(state.copyWith(searchResults: results, isLoadingSearch: false));
    } on ServerException catch (e) {
      emit(state.copyWith(isLoadingSearch: false, errorMessage: e.message));
    } catch (e) {
      emit(state.copyWith(isLoadingSearch: false, errorMessage: e.toString()));
    }
  }

  Future<void> loadProductDetails(ProductEntity initialProduct) async {
    emit(
      state.copyWith(
        selectedProduct: initialProduct,
        isLoadingDetails: true,
        clearError: true,
      ),
    );
    try {
      final fullProduct =
          await _repository.getProductDetails(initialProduct.id);
      emit(
        state.copyWith(
          selectedProduct: fullProduct,
          isLoadingDetails: false,
        ),
      );
    } catch (_) {
      emit(state.copyWith(isLoadingDetails: false));
    }
  }

  Future<void> toggleFavorite(String productId) async {
    final updated = await _repository.toggleFavorite(productId);
    emit(state.copyWith(favoriteIds: updated));
  }
}

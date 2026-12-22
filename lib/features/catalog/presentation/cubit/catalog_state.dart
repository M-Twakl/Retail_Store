import 'package:equatable/equatable.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/entities/product_entity.dart';

class CatalogState extends Equatable {
  final List<CategoryEntity> categories;
  final List<ProductEntity> popularDeals;
  final List<ProductEntity> categoryProducts;
  final List<ProductEntity> searchResults;
  final ProductEntity? selectedProduct;
  final Set<String> favoriteIds;
  final String searchQuery;
  final bool isLoadingHome;
  final bool isLoadingCategoryProducts;
  final bool isLoadingSearch;
  final bool isLoadingDetails;
  final String? errorMessage;

  const CatalogState({
    this.categories = const [],
    this.popularDeals = const [],
    this.categoryProducts = const [],
    this.searchResults = const [],
    this.selectedProduct,
    this.favoriteIds = const {},
    this.searchQuery = '',
    this.isLoadingHome = false,
    this.isLoadingCategoryProducts = false,
    this.isLoadingSearch = false,
    this.isLoadingDetails = false,
    this.errorMessage,
  });

  CatalogState copyWith({
    List<CategoryEntity>? categories,
    List<ProductEntity>? popularDeals,
    List<ProductEntity>? categoryProducts,
    List<ProductEntity>? searchResults,
    ProductEntity? selectedProduct,
    Set<String>? favoriteIds,
    String? searchQuery,
    bool? isLoadingHome,
    bool? isLoadingCategoryProducts,
    bool? isLoadingSearch,
    bool? isLoadingDetails,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CatalogState(
      categories: categories ?? this.categories,
      popularDeals: popularDeals ?? this.popularDeals,
      categoryProducts: categoryProducts ?? this.categoryProducts,
      searchResults: searchResults ?? this.searchResults,
      selectedProduct: selectedProduct ?? this.selectedProduct,
      favoriteIds: favoriteIds ?? this.favoriteIds,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoadingHome: isLoadingHome ?? this.isLoadingHome,
      isLoadingCategoryProducts:
          isLoadingCategoryProducts ?? this.isLoadingCategoryProducts,
      isLoadingSearch: isLoadingSearch ?? this.isLoadingSearch,
      isLoadingDetails: isLoadingDetails ?? this.isLoadingDetails,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        categories,
        popularDeals,
        categoryProducts,
        searchResults,
        selectedProduct,
        favoriteIds,
        searchQuery,
        isLoadingHome,
        isLoadingCategoryProducts,
        isLoadingSearch,
        isLoadingDetails,
        errorMessage,
      ];
}

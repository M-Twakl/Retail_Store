import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_form_field.dart';
import '../../domain/entities/product_entity.dart';
import '../cubit/catalog_cubit.dart';
import '../cubit/catalog_state.dart';
import '../widgets/category_item_widget.dart';
import '../widgets/popular_deal_item_widget.dart';
import 'category_products_screen.dart';
import 'product_details_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key, this.onAddToCart});

  final void Function(ProductEntity product, int quantity)? onAddToCart;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tr('categories'), style: AppTextStyles.kText24Primary),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppFormField(
              hintText: l10n.tr('searchHint'),
              showSearchIcon: true,
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onChanged: (value) => context.read<CatalogCubit>().search(value),
              onFieldSubmitted: (value) =>
                  context.read<CatalogCubit>().search(value),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: BlocBuilder<CatalogCubit, CatalogState>(
                builder: (context, state) {
                  if (state.searchQuery.isNotEmpty) {
                    if (state.isLoadingSearch) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryColor,
                        ),
                      );
                    }
                    if (state.searchResults.isEmpty) {
                      return Center(child: Text(l10n.tr('noResults')));
                    }
                    return GridView.builder(
                      itemCount: state.searchResults.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.78,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 12,
                      ),
                      itemBuilder: (context, index) {
                        final product = state.searchResults[index];
                        return PopularDealItemWidget(
                          product: product,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => ProductDetailsScreen(
                                product: product,
                                onAddToCart: widget.onAddToCart,
                              ),
                            ),
                          ),
                          onAddPressed: () {
                            widget.onAddToCart?.call(product, 1);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${product.name} — ${l10n.tr('addedToCart')}',
                                ),
                                backgroundColor: AppColors.green,
                              ),
                            );
                          },
                        );
                      },
                    );
                  }

                  if (state.isLoadingHome && state.categories.isEmpty) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    );
                  }

                  return GridView.builder(
                    itemCount: state.categories.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 0.78,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 12,
                    ),
                    itemBuilder: (context, index) {
                      final category = state.categories[index];
                      final color = CategoryItemWidget
                          .palette[index % CategoryItemWidget.palette.length];
                      return CategoryItemWidget(
                        backgroundColor: color,
                        img: category.thumbnail,
                        title: category.name,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => CategoryProductsScreen(
                              categoryName: category.name,
                              onAddToCart: widget.onAddToCart,
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

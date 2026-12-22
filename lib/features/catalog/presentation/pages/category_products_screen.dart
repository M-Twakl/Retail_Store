import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/product_entity.dart';
import '../cubit/catalog_cubit.dart';
import '../cubit/catalog_state.dart';
import '../widgets/popular_deal_item_widget.dart';
import 'product_details_screen.dart';

class CategoryProductsScreen extends StatefulWidget {
  const CategoryProductsScreen({
    super.key,
    required this.categoryName,
    this.onAddToCart,
  });

  final String categoryName;
  final void Function(ProductEntity product, int quantity)? onAddToCart;

  @override
  State<CategoryProductsScreen> createState() => _CategoryProductsScreenState();
}

class _CategoryProductsScreenState extends State<CategoryProductsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CatalogCubit>().loadProductsByCategory(widget.categoryName);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.primaryColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(widget.categoryName, style: AppTextStyles.kText24Primary),
      ),
      body: BlocBuilder<CatalogCubit, CatalogState>(
        builder: (context, state) {
          if (state.isLoadingCategoryProducts) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryColor),
            );
          }
          if (state.errorMessage != null && state.categoryProducts.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.errorMessage!),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => context
                        .read<CatalogCubit>()
                        .loadProductsByCategory(widget.categoryName),
                    child: Text(l10n.tr('retry')),
                  ),
                ],
              ),
            );
          }
          if (state.categoryProducts.isEmpty) {
            return Center(child: Text(l10n.tr('noResults')));
          }
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: state.categoryProducts.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.78,
              crossAxisSpacing: 10,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              final product = state.categoryProducts[index];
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
                      content: Text('${product.name} — ${l10n.tr('addedToCart')}'),
                      backgroundColor: AppColors.green,
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

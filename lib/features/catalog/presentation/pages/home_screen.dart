import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/product_entity.dart';
import '../cubit/catalog_cubit.dart';
import '../cubit/catalog_state.dart';
import '../widgets/category_item_widget.dart';
import '../widgets/popular_deal_item_widget.dart';
import 'category_products_screen.dart';
import 'product_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.onSeeAllCategories,
    this.onAddToCart,
  });

  final VoidCallback? onSeeAllCategories;
  final void Function(ProductEntity product, int quantity)? onAddToCart;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<CatalogCubit>();
    if (cubit.state.categories.isEmpty) {
      cubit.loadHomeData();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textColor = AppTextStyles.adaptiveTextColor(context);

    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<CatalogCubit, CatalogState>(
          listener: (context, state) {
            if (!state.isLoadingHome && state.popularDeals.isNotEmpty) {
              for (final deal in state.popularDeals.take(5)) {
                precacheImage(
                  CachedNetworkImageProvider(deal.thumbnail),
                  context,
                );
              }
              for (final cat in state.categories.take(5)) {
                precacheImage(
                  CachedNetworkImageProvider(cat.thumbnail),
                  context,
                );
              }
            }
          },
          builder: (context, state) {
            return RefreshIndicator(
              color: AppColors.primaryColor,
              onRefresh: () => context.read<CatalogCubit>().loadHomeData(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset(AppAssets.complimentaryImage, height: 220),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.tr('categories'),
                          style: AppTextStyles.kText22Brown
                              .copyWith(color: textColor),
                        ),
                        TextButton(
                          onPressed: widget.onSeeAllCategories,
                          child: Text(
                            l10n.tr('seeAll'),
                            style: AppTextStyles.kText18Primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (state.isLoadingHome && state.categories.isEmpty)
                      const SizedBox(
                        height: 140,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primaryColor,
                          ),
                        ),
                      )
                    else if (state.errorMessage != null &&
                        state.categories.isEmpty)
                      SizedBox(
                        height: 140,
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(state.errorMessage!),
                              TextButton(
                                onPressed: () =>
                                    context.read<CatalogCubit>().loadHomeData(),
                                child: Text(l10n.tr('retry')),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      SizedBox(
                        height: 140,
                        child: ListView.builder(
                          itemCount: state.categories.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            final category = state.categories[index];
                            final color = CategoryItemWidget.palette[
                                index % CategoryItemWidget.palette.length];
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
                        ),
                      ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.tr('popularDeals'),
                          style: AppTextStyles.kText22Brown
                              .copyWith(color: textColor),
                        ),
                        TextButton(
                          onPressed: widget.onSeeAllCategories,
                          child: Text(
                            l10n.tr('seeAll'),
                            style: AppTextStyles.kText18Primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (state.isLoadingHome && state.popularDeals.isEmpty)
                      const SizedBox(
                        height: 210,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primaryColor,
                          ),
                        ),
                      )
                    else
                      SizedBox(
                        height: 215,
                        child: ListView.builder(
                          itemCount: state.popularDeals.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            final product = state.popularDeals[index];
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
                        ),
                      ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

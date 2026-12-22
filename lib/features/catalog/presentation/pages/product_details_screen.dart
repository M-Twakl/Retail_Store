import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/price_helper.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/network_image_with_fallback.dart';
import '../../domain/entities/product_entity.dart';
import '../cubit/catalog_cubit.dart';
import '../cubit/catalog_state.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({
    super.key,
    required this.product,
    this.onAddToCart,
  });

  final ProductEntity product;
  final void Function(ProductEntity product, int quantity)? onAddToCart;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _quantity = 1;

  @override
  void initState() {
    super.initState();
    context.read<CatalogCubit>().loadProductDetails(widget.product);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textColor = AppTextStyles.adaptiveTextColor(context);
    final secondaryColor = AppTextStyles.adaptiveSecondaryColor(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<CatalogCubit, CatalogState>(
      builder: (context, state) {
        final product = (state.selectedProduct?.id == widget.product.id)
            ? state.selectedProduct!
            : widget.product;
        final isFavorite = state.favoriteIds.contains(product.id);
        final descriptionText = product.description.isNotEmpty
            ? product.description
            : '${product.name} — ${product.category.isNotEmpty ? product.category : "Fresh grocery item"}';

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: AppColors.primaryColor),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: Hero(
                            tag: 'product_${product.id}',
                            child: NetworkImageWithFallback(
                              imageUrl: product.thumbnail,
                              height: 240,
                              width: 240,
                              fit: BoxFit.cover,
                              memCacheSize: 720,
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Text(
                          product.name,
                          style: AppTextStyles.kText24Brown.copyWith(
                            color: textColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              PriceHelper.format(product.price),
                              style: AppTextStyles.kText24Brown.copyWith(
                                color: textColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              l10n.tr('perUnit'),
                              style: TextStyle(
                                fontSize: 15,
                                color: secondaryColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        if (state.isLoadingDetails && product.description.isEmpty)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12.0),
                            child: Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          )
                        else
                          Text(
                            descriptionText,
                            maxLines: 6,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              height: 1.5,
                              color: secondaryColor,
                            ),
                          ),
                        const SizedBox(height: 28),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 50,
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? AppColors.darkFillFormField
                                      : AppColors.fillFormField,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    _QtyCircleButton(
                                      icon: Icons.remove,
                                      onTap: () {
                                        if (_quantity > 1) {
                                          setState(() => _quantity--);
                                        }
                                      },
                                    ),
                                    Text(
                                      '$_quantity',
                                      style: AppTextStyles.kText20Brown
                                          .copyWith(color: textColor),
                                    ),
                                    _QtyCircleButton(
                                      icon: Icons.add,
                                      onTap: () => setState(() => _quantity++),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            IconButton(
                              onPressed: () => context
                                  .read<CatalogCubit>()
                                  .toggleFavorite(product.id),
                              icon: Icon(
                                isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: AppColors.primaryColor,
                                size: 30,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: AppButton(
                    text: l10n.tr('addToCart'),
                    onPressed: () {
                      widget.onAddToCart?.call(product, _quantity);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${product.name} (x$_quantity) — ${l10n.tr('addedToCart')}',
                          ),
                          backgroundColor: AppColors.green,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _QtyCircleButton extends StatelessWidget {
  const _QtyCircleButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: CircleAvatar(
        radius: 18,
        backgroundColor: isDark ? AppColors.darkCard : AppColors.whiteColor,
        child: Icon(
          icon,
          size: 20,
          color: AppTextStyles.adaptiveTextColor(context),
        ),
      ),
    );
  }
}

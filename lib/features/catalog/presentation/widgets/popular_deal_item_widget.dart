import 'package:flutter/material.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/price_helper.dart';
import '../../../../core/widgets/network_image_with_fallback.dart';
import '../../domain/entities/product_entity.dart';

class PopularDealItemWidget extends StatelessWidget {
  const PopularDealItemWidget({
    super.key,
    required this.product,
    this.onTap,
    this.onAddPressed,
  });

  final ProductEntity product;
  final VoidCallback? onTap;
  final VoidCallback? onAddPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textColor = AppTextStyles.adaptiveTextColor(context);
    final cardColor = Theme.of(context).cardColor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 155,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Hero(
                tag: 'product_${product.id}',
                child: NetworkImageWithFallback(
                  imageUrl: product.thumbnail,
                  borderRadius: BorderRadius.circular(14),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.kText17Brown.copyWith(
                color: textColor,
                fontSize: 15,
              ),
            ),
            Text(
              l10n.tr('unitPriceLabel'),
              style: TextStyle(
                fontSize: 12,
                color: AppTextStyles.adaptiveSecondaryColor(context),
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  PriceHelper.format(product.price),
                  style: AppTextStyles.kText20Primary.copyWith(fontSize: 17),
                ),
                InkWell(
                  onTap: onAddPressed,
                  borderRadius: BorderRadius.circular(20),
                  child: const CircleAvatar(
                    radius: 17,
                    backgroundColor: AppColors.green,
                    child: Icon(
                      Icons.add,
                      size: 20,
                      color: AppColors.whiteColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

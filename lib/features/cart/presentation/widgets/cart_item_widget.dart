import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/price_helper.dart';
import '../../../../core/widgets/network_image_with_fallback.dart';
import '../../domain/entities/cart_item_entity.dart';

class CartItemWidget extends StatelessWidget {
  const CartItemWidget({
    super.key,
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
    required this.onDismissed,
  });

  final CartItemEntity item;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onDismissed;

  @override
  Widget build(BuildContext context) {
    final textColor = AppTextStyles.adaptiveTextColor(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Dismissible(
      key: ValueKey(item.product.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismissed(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: AppColors.red,
        child: const Icon(Icons.delete, color: AppColors.whiteColor, size: 28),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            child: Row(
              children: [
                NetworkImageWithFallback(
                  imageUrl: item.product.thumbnail,
                  width: 68,
                  height: 68,
                  borderRadius: BorderRadius.circular(12),
                  fit: BoxFit.cover,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.product.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.kText20Brown.copyWith(
                          color: textColor,
                          fontSize: 17,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 32,
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.darkFillFormField
                                  : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                InkWell(
                                  onTap: onDecrement,
                                  child: CircleAvatar(
                                    radius: 12,
                                    backgroundColor: isDark
                                        ? AppColors.darkCard
                                        : AppColors.whiteColor,
                                    child: Icon(
                                      Icons.remove,
                                      size: 16,
                                      color: textColor,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12.0,
                                  ),
                                  child: Text(
                                    '${item.quantity}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: textColor,
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: onIncrement,
                                  child: CircleAvatar(
                                    radius: 12,
                                    backgroundColor: isDark
                                        ? AppColors.darkCard
                                        : AppColors.whiteColor,
                                    child: Icon(
                                      Icons.add,
                                      size: 16,
                                      color: textColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            PriceHelper.format(item.totalPrice),
                            style: AppTextStyles.kText20Brown.copyWith(
                              color: textColor,
                              fontSize: 17,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
        ],
      ),
    );
  }
}

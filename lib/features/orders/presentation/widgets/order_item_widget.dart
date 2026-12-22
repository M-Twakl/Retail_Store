import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/price_helper.dart';
import '../../domain/entities/order_entity.dart';

class OrderItemWidget extends StatelessWidget {
  const OrderItemWidget({
    super.key,
    required this.order,
    this.onMarkDelivered,
    this.onCancel,
  });

  final OrderEntity order;
  final VoidCallback? onMarkDelivered;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textColor = AppTextStyles.adaptiveTextColor(context);
    final formattedDate = DateFormat.yMMMd().format(order.createdAt);

    final (statusLabel, statusColor) = switch (order.status) {
      OrderStatus.processing => (l10n.tr('processing'), AppColors.primaryColor),
      OrderStatus.delivered => (l10n.tr('delivered'), AppColors.green),
      OrderStatus.cancelled => (l10n.tr('cancelled'), AppColors.red),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.primaryColor,
                child: Icon(
                  Icons.shopping_basket_outlined,
                  color: AppColors.whiteColor,
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.orderNumber,
                      style: AppTextStyles.kText22Brown
                          .copyWith(color: textColor, fontSize: 18),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      statusLabel,
                      style: TextStyle(fontSize: 14, color: statusColor),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formattedDate,
                      style: AppTextStyles.kText17Brown.copyWith(
                        color: AppTextStyles.adaptiveSecondaryColor(context),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                PriceHelper.format(order.total),
                style: AppTextStyles.kText20Primary,
              ),
            ],
          ),
          if (order.status == OrderStatus.processing)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: onCancel,
                    child: Text(
                      l10n.tr('cancelOrder'),
                      style: const TextStyle(color: AppColors.red),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: onMarkDelivered,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.green,
                      foregroundColor: AppColors.whiteColor,
                    ),
                    child: Text(l10n.tr('markDelivered')),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

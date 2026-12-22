import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/price_helper.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../orders/presentation/cubit/orders_cubit.dart';
import '../cubit/cart_cubit.dart';
import '../cubit/cart_state.dart';
import '../widgets/cart_item_widget.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, this.onOrderPlaced});

  final VoidCallback? onOrderPlaced;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textColor = AppTextStyles.adaptiveTextColor(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tr('cart'), style: AppTextStyles.kText24Primary),
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state.items.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.shopping_cart_outlined,
                    size: 64,
                    color: AppColors.lightGrey,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.tr('emptyCart'),
                    style: AppTextStyles.kText20Brown
                        .copyWith(color: textColor),
                  ),
                ],
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: state.items.length,
                  itemBuilder: (context, index) {
                    final item = state.items[index];
                    return CartItemWidget(
                      item: item,
                      onIncrement: () => context
                          .read<CartCubit>()
                          .updateQuantity(item.product.id, item.quantity + 1),
                      onDecrement: () => context
                          .read<CartCubit>()
                          .updateQuantity(item.product.id, item.quantity - 1),
                      onDismissed: () =>
                          context.read<CartCubit>().removeItem(item.product.id),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.tr('total'),
                          style: AppTextStyles.kText20Brown
                              .copyWith(color: textColor),
                        ),
                        Text(
                          PriceHelper.format(state.subtotal),
                          style: AppTextStyles.kText24Primary,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    AppButton(
                      text: l10n.tr('checkOut'),
                      onPressed: () async {
                        await context.read<OrdersCubit>().placeOrder(
                              total: state.subtotal,
                              itemsCount: state.totalCount,
                            );
                        if (!context.mounted) return;
                        await context.read<CartCubit>().clearCart();
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(l10n.tr('orderPlaced')),
                            backgroundColor: AppColors.green,
                          ),
                        );
                        onOrderPlaced?.call();
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

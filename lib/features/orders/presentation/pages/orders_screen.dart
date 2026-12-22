import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/order_entity.dart';
import '../cubit/orders_cubit.dart';
import '../cubit/orders_state.dart';
import '../widgets/order_item_widget.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textColor = AppTextStyles.adaptiveTextColor(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.tr('orders'), style: AppTextStyles.kText24Primary),
          bottom: TabBar(
            labelColor: AppColors.primaryColor,
            unselectedLabelColor: AppColors.lightGrey,
            indicatorColor: AppColors.primaryColor,
            indicatorWeight: 3,
            labelStyle: AppTextStyles.kText17Brown.copyWith(color: textColor),
            tabs: [
              Tab(text: l10n.tr('ongoing')),
              Tab(text: l10n.tr('history')),
            ],
          ),
        ),
        body: BlocBuilder<OrdersCubit, OrdersState>(
          builder: (context, state) {
            return TabBarView(
              children: [
                state.ongoingOrders.isEmpty
                    ? Center(child: Text(l10n.tr('noOngoingOrders')))
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        itemCount: state.ongoingOrders.length,
                        separatorBuilder: (_, __) => const Divider(),
                        itemBuilder: (context, index) {
                          final order = state.ongoingOrders[index];
                          return OrderItemWidget(
                            order: order,
                            onMarkDelivered: () => context
                                .read<OrdersCubit>()
                                .updateStatus(order.id, OrderStatus.delivered),
                            onCancel: () => context
                                .read<OrdersCubit>()
                                .updateStatus(order.id, OrderStatus.cancelled),
                          );
                        },
                      ),
                state.historyOrders.isEmpty
                    ? Center(child: Text(l10n.tr('noOrderHistory')))
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        itemCount: state.historyOrders.length,
                        separatorBuilder: (_, __) => const Divider(),
                        itemBuilder: (context, index) => OrderItemWidget(
                          order: state.historyOrders[index],
                        ),
                      ),
              ],
            );
          },
        ),
      ),
    );
  }
}

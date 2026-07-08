import 'package:first_iti_project/features/widgets/order_item.dart';
import 'package:flutter/material.dart';

import '../../../../core/helpers/app_colors.dart';
import '../../../../core/helpers/app_text_styles.dart';

class OrdersScreen extends StatelessWidget {
   OrdersScreen({super.key});

  final List<Map<String, dynamic>> orders = [
    {
      'orderNum': 'Order #345',
      'status': 'Delivered',
      'statusColor': AppColors.green,
      'date': 'October 26, 2014',
      'price': r'$700',
    },
    {
      'orderNum': 'Order #346',
      'status': 'Cancelled',
      'statusColor': AppColors.red,
      'date': 'October 14, 2016',
      'price': r'$452',
    },
    {
      'orderNum': 'Order #347',
      'status': 'Delivered',
      'statusColor': AppColors.green,
      'date': 'July 26, 2017',
      'price': r'$281',
    },
    {
      'orderNum': 'Order #345',
      'status': 'Delivered',
      'statusColor': AppColors.green,
      'date': 'October 26, 2014',
      'price': r'$700',
    },
    {
      'orderNum': 'Order #346',
      'status': 'Cancelled',
      'statusColor': AppColors.red,
      'date': 'October 14, 2016',
      'price': r'$452',
    },
    {
      'orderNum': 'Order #347',
      'status': 'Delivered',
      'statusColor': AppColors.green,
      'date': 'July 26, 2017',
      'price': r'$281',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 1,
      child: Scaffold(
          backgroundColor: AppColors.whiteColor,
          appBar: AppBar(
            backgroundColor: AppColors.whiteColor,
            centerTitle: true,
            title: Text(
                'Orders',
                style: AppTextStyles.kText24Primary
            ),
            bottom: TabBar(
              labelColor: AppColors.primaryColor,
                unselectedLabelColor: AppColors.lightGrey,
                indicatorColor: AppColors.primaryColor,
                indicatorWeight: 3,
                labelStyle: AppTextStyles.kText17Brown,
                tabs: [Tab(text: 'Ongoing'),Tab(text: 'History')]),
          ),
          body: TabBarView(
            children: [
              Center(child: Text("No ongoing orders"),),
              ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 10),
                itemCount: orders.length,
                separatorBuilder: (context, index) =>
                Divider(
                  color: AppColors.lightGrey,
                  thickness: 0.3,
                  height: 30,
                ),
                  itemBuilder: (context, index) {
                    final order = orders[index];
                    return OrderItem(
                        orderNumber: order['orderNum'],
                        status: order['status'],
                        statusColor: order['statusColor'],
                        date: order['date'],
                        price: order['price']
                    );
                  },
              ),
            ],

          )
      ),
    );
  }
}

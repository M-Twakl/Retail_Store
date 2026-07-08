import 'package:first_iti_project/core/helpers/app_text_styles.dart';
import 'package:flutter/material.dart';
import '../../core/helpers/app_colors.dart';


class OrderItem extends StatelessWidget {
  const OrderItem({super.key,
    required this.orderNumber,
    required this.status,
    required this.statusColor,
    required this.date,
    required this.price,
  });

  final String orderNumber;
  final String status;
  final Color statusColor;
  final String date;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          CircleAvatar(
            radius: 25,
            backgroundColor: AppColors.primaryColor,
            child: Icon(Icons.shopping_basket_outlined, color: AppColors.whiteColor, size: 28),
          ),
          SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  orderNumber,
                  style: AppTextStyles.kText22Brown
                ),
                SizedBox(height: 5),
                Text(
                  status,
                  style: TextStyle(
                    fontSize: 14,
                    color: statusColor,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  date,
                  style: AppTextStyles.kText17Brown
                ),
              ],
            ),

          ),
          Text(
            price,
            style: AppTextStyles.kText20Primary
          ),
        ],
      ),
    );
  }
}

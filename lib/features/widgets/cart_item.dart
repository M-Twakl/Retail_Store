import 'package:first_iti_project/core/helpers/app_colors.dart';
import 'package:first_iti_project/core/helpers/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'counter.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,required this.title,
    required this.img,required this.price
  });

  final String title;
  final String img;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key : UniqueKey(),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 20),
        color: Colors.red,
        child: Icon(Icons.delete, color: AppColors.whiteColor, size: 30),
      ),

      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            margin: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              spacing: 18,
              children: [
                Expanded(
                    child: Image.asset(img)
                ),
                Expanded(
                  flex: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                          title,
                          style: AppTextStyles.kText20Brown
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Counter(),
                          Text(
                            price,
                            style: AppTextStyles.kText20Brown
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider()
        ],
      ),
    );
  }
}
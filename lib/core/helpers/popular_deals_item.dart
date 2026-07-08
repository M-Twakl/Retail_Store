import 'package:first_iti_project/core/helpers/app_colors.dart';
import 'package:first_iti_project/core/helpers/app_text_styles.dart';
import 'package:flutter/material.dart';

class PopularsDealsItem extends StatelessWidget {
  const PopularsDealsItem({
    super.key,required this.title,
    required this.img, required this.price
  });

  final String img;
  final String title;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 185,
      width: 150,
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      margin: EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(20)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
              child: Image.asset(img)
          ),
          Text(
              title,
              style: AppTextStyles.kText17Brown
          ),
          Text(
              '1kg.price',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color:AppColors.lightGrey
              )
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                  price,
                  style: AppTextStyles.kText20Primary
              ),
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.green,
                child: Icon(
                  Icons.add,
                  color: AppColors.whiteColor,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
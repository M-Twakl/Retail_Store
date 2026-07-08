import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    this.backgroundColor = AppColors.meatBackground,
    required this.img,
    required this.title
  });

  final Color? backgroundColor;
  final String img;
  final String title;


  @override
  Widget build(BuildContext context) {
    return
      Column(
        children: [
          CircleAvatar(
            backgroundColor: backgroundColor,
            radius: 65,
            child: Image.asset(img, height: 120,),
          ),
          SizedBox(height: 5),
          Text(title,
              style: AppTextStyles.kText17Brown
          )
        ],
      );
  }
}
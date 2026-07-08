import 'package:first_iti_project/core/helpers/app_colors.dart';
import 'package:first_iti_project/core/helpers/app_text_styles.dart';
import 'package:flutter/material.dart';

class ProfileListTileItem extends StatelessWidget {
   ProfileListTileItem({
    super.key, required this.title, required this.icon,
    this.showArrow=true
  });

  final String title;
  final IconData icon;
  bool? showArrow;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.brownText,size: 35),
      title: Text(
          title,
          style: AppTextStyles.kText22Brown
      ),
      trailing:
      showArrow == false? SizedBox.shrink() :
      Icon(Icons.arrow_forward_ios, color: AppColors.brownText)
    );
  }
}
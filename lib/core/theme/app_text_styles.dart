import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const kText20Brown = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.brownText,
  );
  static const kText22Brown = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.brownText,
  );
  static const kText24Brown = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.brownText,
  );
  static const kText17White = TextStyle(
    fontSize: 17,
    color: Colors.white,
  );
  static const kText24Primary = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryColor,
  );
  static const kText28Primary = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryColor,
  );
  static const kText20Primary = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryColor,
  );
  static const kText18Primary = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: AppColors.primaryColor,
  );
  static const kText17Brown = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w500,
    color: AppColors.brownText,
  );

  static Color adaptiveTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.darkTextPrimary
        : AppColors.brownText;
  }

  static Color adaptiveSecondaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.darkTextSecondary
        : AppColors.lightGrey;
  }
}

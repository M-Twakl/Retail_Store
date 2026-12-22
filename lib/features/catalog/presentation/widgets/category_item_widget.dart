import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/network_image_with_fallback.dart';

class CategoryItemWidget extends StatelessWidget {
  const CategoryItemWidget({
    super.key,
    required this.img,
    required this.title,
    this.backgroundColor = AppColors.meatBackground,
    this.onTap,
  });

  final Color backgroundColor;
  final String img;
  final String title;
  final VoidCallback? onTap;

  static const List<Color> palette = [
    AppColors.lightPurple,
    AppColors.orangeBackground,
    AppColors.meatBackground,
    AppColors.lightYellow,
    AppColors.juiceBackground,
    AppColors.milkBackground,
    AppColors.lightPink,
    AppColors.lightBrown,
    AppColors.handWashBackground,
    AppColors.purple,
  ];

  @override
  Widget build(BuildContext context) {
    final textColor = AppTextStyles.adaptiveTextColor(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              backgroundColor: backgroundColor,
              radius: 48,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: ClipOval(
                  child: NetworkImageWithFallback(
                    imageUrl: img,
                    width: 72,
                    height: 72,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: 96,
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: AppTextStyles.kText17Brown.copyWith(
                  color: textColor,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

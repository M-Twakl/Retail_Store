import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';

class ProfileItemWidget extends StatelessWidget {
  const ProfileItemWidget({
    super.key,
    required this.title,
    required this.icon,
    this.showArrow = true,
    this.onTap,
  });

  final String title;
  final IconData icon;
  final bool showArrow;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textColor = AppTextStyles.adaptiveTextColor(context);
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: textColor, size: 28),
      title: Text(
        title,
        style: AppTextStyles.kText20Brown.copyWith(
          color: textColor,
          fontSize: 18,
        ),
      ),
      trailing: showArrow
          ? Icon(Icons.arrow_forward_ios, size: 18, color: textColor)
          : const SizedBox.shrink(),
    );
  }
}

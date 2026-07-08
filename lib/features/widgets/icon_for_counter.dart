import 'package:flutter/material.dart';

import '../../core/helpers/app_colors.dart';

class IconForCounter extends StatelessWidget {
  const IconForCounter({
    super.key,
    required this.icon,
  });

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      decoration: BoxDecoration(
          color: AppColors.whiteColor,
          shape: BoxShape.circle
      ),
      child: Icon(icon),
    );
  }
}
import 'package:first_iti_project/core/helpers/app_colors.dart';
import 'package:flutter/material.dart';

class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    super.key, required this.text,
    this.onPressed
  });
  final String text;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(onPressed: onPressed,
        style: OutlinedButton.styleFrom(
            fixedSize: Size(double.infinity, 50),
            side: BorderSide(color: AppColors.primaryColor, width: 2)
        ),
        child: Text(text,
          style: TextStyle(fontSize: 22, color: AppColors.primaryColor,),
        )
    );
  }
}
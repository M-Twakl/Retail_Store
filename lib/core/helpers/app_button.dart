

import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key, required this.text,
    this.onPressed
  });
  final String text;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xffFF5E00
          ),
          fixedSize: Size(double.infinity, 50)
      ),
      child: Text(
        text,
        style: TextStyle(
            fontSize: 22,
            color: Colors.white
        ),
      ),
    );
  }
}
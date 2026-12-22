import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppFormField extends StatelessWidget {
   AppFormField({
    super.key, required this.hintText,
     this.showEyeIcon=false,
     this.showSearchIcon=false
  });

  final String hintText;
  bool? showEyeIcon;
  bool? showSearchIcon;


@override
Widget build(BuildContext context) {
  return TextFormField(
    decoration: InputDecoration(
        prefixIcon:
        showSearchIcon==false?
            SizedBox.shrink():
        Icon(
          Icons.search,
            color: AppColors.lightGrey
        )
        ,
        suffixIcon:
        showEyeIcon==false?
            SizedBox.shrink():
        Icon(
            Icons.remove_red_eye,
            color: AppColors.primaryColor,
        ),
        hintText: hintText,
        fillColor: AppColors.fillFormField,
        filled: true,
        hintStyle: TextStyle(
          color: AppColors.formFieldText,
          fontSize: 20,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.formFieldText),
        )
    ),
  );
}
}
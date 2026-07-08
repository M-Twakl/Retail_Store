import 'package:first_iti_project/core/helpers/app_assets.dart';
import 'package:first_iti_project/core/helpers/app_colors.dart';
import 'package:first_iti_project/core/helpers/app_text_styles.dart';
import 'package:first_iti_project/features/home_navigator/screens/home_page/home_view.dart';
import 'package:first_iti_project/features/home_navigator/view.dart';
import 'package:first_iti_project/features/login/signin_view.dart';
import 'package:flutter/material.dart';

import '../../core/helpers/app_button.dart';
import '../../core/helpers/app_form_field.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        centerTitle: true,
        leading: Icon(
          Icons.arrow_back_ios, color: AppColors.primaryColor,
        ),
        title: Text(
          'Sign Up',
          style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryColor
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 40.0),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 50),
                Image.asset(AppAssets.signUpImage, height: 400),
                SizedBox(height: 20),
                Text('Please enter your information to \n create an account.',
                  style: AppTextStyles.kText20Brown,
                  textAlign: TextAlign.left,
                ),
                SizedBox(height: 20),
                AppFormField(
                    hintText:'Email'
                ),
                SizedBox(height: 10),
                AppFormField(
                  hintText : 'Password',
                  showEyeIcon : true
                ),
                SizedBox(height: 10),
                AppFormField(
                    hintText : 'Confirm Password',
                    showEyeIcon : true
                ),
                SizedBox(height: 30),
                AppButton(
                  text : 'Sign Up',
                  onPressed : () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                          builder: (context) => HomeVav()
                      )
                  ),
                ),
              ]
          ),
        ),
      ),
    );
  }
}
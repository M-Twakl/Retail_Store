import 'package:first_iti_project/core/helpers/app_assets.dart';
import 'package:first_iti_project/core/helpers/app_colors.dart';
import 'package:first_iti_project/core/helpers/app_text_styles.dart';
import 'package:first_iti_project/features/home_navigator/screens/home_page/home_view.dart';
import 'package:first_iti_project/features/home_navigator/view.dart';
import 'package:flutter/material.dart';
import '../../core/helpers/app_button.dart';
import '../../core/helpers/app_form_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
          'Sign in',
          style: AppTextStyles.kText24Primary,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 20.0),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 50),
                Image.asset(AppAssets.signInImage, height: 400),
                SizedBox(height: 20),
                Text('Enter your Email and \n password to access your account',
                  style: AppTextStyles.kText20Brown,
                  textAlign: TextAlign.left,
                ),
                SizedBox(height: 20),

                AppFormField(
                    hintText : 'Email'
                ),

                SizedBox(height: 20),

                AppFormField(hintText: 'Password',showEyeIcon: true),

                SizedBox(height: 5),
                Text('Forgote Password',
                  style: AppTextStyles.kText20Primary,
                  textAlign: TextAlign.right,
                ),
                SizedBox(height: 20),

                AppButton(
                  text : 'Sign In',
                  onPressed : () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                          builder: (context) => HomeVav()
                      )
                  ),
                ),

                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                        'Don\'t have an account?',
                      style: AppTextStyles.kText17Brown,
                    ),
                    SizedBox(width: 5),
                    Text('Sign up',
                      style: AppTextStyles.kText20Primary,
                    )
                  ]
                ),
              ]
          ),
        ),
      ),
    );
  }
}





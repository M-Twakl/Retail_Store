import 'package:first_iti_project/core/helpers/app_assets.dart';
import 'package:first_iti_project/core/helpers/app_colors.dart';
import 'package:first_iti_project/core/helpers/app_text_styles.dart';
import 'package:first_iti_project/features/home_navigator/view.dart';
import 'package:first_iti_project/features/on_boarding/on_boarding_view.dart';
import 'package:first_iti_project/features/signup/signup_view.dart';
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
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, size: 28),
          color: AppColors.primaryColor,
          onPressed: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => OnBoarding()),
          ),
        ),
        title: Text('Sign in', style: AppTextStyles.kText28Primary),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 50),
              Image.asset(AppAssets.signInImage, height: 250),
              SizedBox(height: 20),
              Text(
                'Enter your Email and \npassword to access your account',
                style: AppTextStyles.kText20Brown,
                textAlign: TextAlign.left,
              ),
              SizedBox(height: 20),

              AppFormField(hintText: 'Email'),

              SizedBox(height: 20),

              AppFormField(hintText: 'Password', showEyeIcon: true),

              SizedBox(height: 5),
              Text(
                'Forgote Password',
                style: AppTextStyles.kText20Primary,
                textAlign: TextAlign.right,
              ),
              SizedBox(height: 20),

              AppButton(
                text: 'Sign In',
                onPressed: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => HomeVav()),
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
                  TextButton(
                    child: Text('Sign up', style: AppTextStyles.kText20Primary),
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => SignupScreen()),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

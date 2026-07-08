import 'package:first_iti_project/core/helpers/app_assets.dart';
import 'package:first_iti_project/core/helpers/app_colors.dart';
import 'package:first_iti_project/core/helpers/app_text_styles.dart';
import 'package:first_iti_project/features/login/signin_view.dart';
import 'package:first_iti_project/features/signup/signup_view.dart';
import 'package:flutter/material.dart';
import '../../core/helpers/app_button.dart';
import '../../core/helpers/app_outlined_button.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 50),
              Image.asset(AppAssets.onBoardingImage, height: 400),
              SizedBox(height: 40),
              Text('Welcome to our app',
              style: AppTextStyles.kText20Brown,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),
              Text('Shop online and get groceries \n delivered from stores to your home \n in as fast as 1 hour ',
                style: AppTextStyles.kText20Brown,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),
              AppButton(
                text : 'Sign Up',
                onPressed : () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                        builder: (context) => SignupScreen()
                    )
                ),
              ),
              SizedBox(height: 40),
              AppOutlinedButton(
                text : 'Sign in',
                onPressed : () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                      builder: (context) => LoginScreen()
                  )
                )
              )
            ]
          ),
        ),
      ),
    );
  }
}



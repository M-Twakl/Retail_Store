import 'package:first_iti_project/core/helpers/app_assets.dart';
import 'package:first_iti_project/core/helpers/app_colors.dart';
import 'package:first_iti_project/core/helpers/app_text_styles.dart';
import 'package:flutter/material.dart';
import '../../../../core/helpers/category_item.dart';
import '../../../../core/helpers/popular_deals_item.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Color> categoryBackgroundColors =[
    AppColors.lightPurple,
    AppColors.orangeBackground,
    AppColors.meatBackground,
    AppColors.meatBackground,
    AppColors.lightPurple,
    AppColors.orangeBackground,
    AppColors.meatBackground,
    AppColors.meatBackground
  ];
  final List<String> categoryImages =[
    AppAssets.grapeImage,
    AppAssets.pumpkinImage,
    AppAssets.meatImage,
    AppAssets.fishImage,
    AppAssets.grapeImage,
    AppAssets.pumpkinImage,
    AppAssets.meatImage,
    AppAssets.fishImage
  ];
  final List<String> categoryTitles =[
    "Fruits", "Vegetables", "Meat", "Fish", "Fruits", "Vegetables", "Meat", "Fish"
  ];
  final List<String> popularDealsImages =[
    AppAssets.appleImage,
    AppAssets.bananaImage,
    AppAssets.bananaImage,
    AppAssets.appleImage,
    AppAssets.bananaImage,
    AppAssets.bananaImage
  ];
  final List<String> popularDealsTitle =["Red Apple", "Original Banana", "po Banana", "Red Apple", "Original Banana", "po Banana"];
  final List<String> popularDealsPrice =[r"$ 4,99", r"$ 5,99", r"$ 4,99", r"$ 4,99", r"$ 5,99", r"$ 4,99"];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(AppAssets.complimentaryImage, height: 250),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Categories',
                    textAlign: TextAlign.left,
                    style: AppTextStyles.kText22Brown,
          
                  ),
                  Text(
                    'see all',
                    textAlign: TextAlign.right,
                    style: AppTextStyles.kText18Primary
                  )
                ]
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 190,
                child: ListView.builder(
                    itemCount: 8,
                    padding: EdgeInsets.symmetric(horizontal:  5.0),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context,index) =>
                      CategoryItem(
                        backgroundColor: categoryBackgroundColors[index],
                        img: categoryImages[index],
                        title: categoryTitles[index]
                      ),
                ),
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Popular deals',
                    textAlign: TextAlign.left,
                    style: AppTextStyles.kText22Brown
          
                  ),
                  Text(
                    'see all',
                    textAlign: TextAlign.right,
                    style: AppTextStyles.kText18Primary
                  )
                ]
              ),
              SizedBox(height: 30),
              SizedBox(
                height: 185,
                child: ListView.builder(
                    itemCount: 6,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context,index) =>
                        PopularsDealsItem(
                        img: popularDealsImages[index],
                        title: popularDealsTitle[index],
                        price: popularDealsPrice[index]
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
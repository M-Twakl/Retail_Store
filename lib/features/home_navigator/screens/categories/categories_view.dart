import 'package:first_iti_project/core/helpers/app_colors.dart';
import 'package:first_iti_project/core/helpers/app_form_field.dart';
import 'package:first_iti_project/core/helpers/app_text_styles.dart';
import 'package:flutter/material.dart';

import '../../../../core/helpers/app_assets.dart';
import '../../../../core/helpers/category_item.dart';

class CategoriesScreen extends StatelessWidget {
   CategoriesScreen({super.key});

  final List<Color> categoryBackgroundColors =[
    AppColors.lightPurple,
    AppColors.orangeBackground,
    AppColors.meatBackground,
    AppColors.meatBackground,
    AppColors.lightYellow,
    AppColors.juiceBackground,
    AppColors.milkBackground,
    AppColors.lightPink,
    AppColors.lightBrown,
    AppColors.juiceBackground,
    AppColors.handWashBackground,
    AppColors.purple,
    AppColors.lightPurple,
    AppColors.orangeBackground,
    AppColors.meatBackground,
    AppColors.meatBackground,
    AppColors.lightYellow,
    AppColors.juiceBackground,
    AppColors.milkBackground,
    AppColors.lightPink,
    AppColors.lightBrown,
    AppColors.juiceBackground,
    AppColors.handWashBackground,
    AppColors.purple
  ];
   final List<String> categoryImages =[
     AppAssets.grapeImage,
     AppAssets.pumpkinImage,
     AppAssets.meatImage,
     AppAssets.fishImage,
     AppAssets.seaFoodImage,
     AppAssets.juiceImage,
     AppAssets.milkImage,
     AppAssets.iceCreamImage,
     AppAssets.cakeImage,
     AppAssets.drinkImage,
     AppAssets.handWashImage,
     AppAssets.grapeImage,
     AppAssets.grapeImage,
     AppAssets.pumpkinImage,
     AppAssets.meatImage,
     AppAssets.fishImage,
     AppAssets.seaFoodImage,
     AppAssets.juiceImage,
     AppAssets.milkImage,
     AppAssets.iceCreamImage,
     AppAssets.cakeImage,
     AppAssets.drinkImage,
     AppAssets.handWashImage,
     AppAssets.grapeImage
   ];
   final List<String> categoryTitles =[
     "Fruits", "Vegetables", "Meat", "Fish", "Sea Food", "Juice", "Egg & Milk", "Ice Cream", "Cake", "Drinks", "Hand Wash", "Others",
     "Fruits", "Vegetables", "Meat", "Fish", "Sea Food", "Juice", "Egg & Milk", "Ice Cream", "Cake", "Drinks", "Hand Wash", "Others"
   ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        centerTitle: true,
        title: Text(
          'Categories',
          style: AppTextStyles.kText24Primary,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal:8.0),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppFormField(
                  hintText: "Search",
                  showSearchIcon: true,
                ),
                Expanded(
                  child: GridView.builder(
                    itemCount: categoryTitles.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 70/100,
                      crossAxisSpacing: 12,
                    ),
                    itemBuilder: (context,index) => CategoryItem(
                      backgroundColor: categoryBackgroundColors[index],
                      img: categoryImages[index],
                      title: categoryTitles[index],
                    ),
                  ),
                )
              ]
          ),
        )
      
    );
  }
}

import 'package:first_iti_project/core/helpers/app_assets.dart';
import 'package:first_iti_project/core/helpers/app_button.dart';
import 'package:first_iti_project/core/helpers/app_colors.dart';
import 'package:first_iti_project/core/helpers/app_text_styles.dart';
import 'package:first_iti_project/features/home_navigator/screens/orders/orders_view.dart';
import 'package:first_iti_project/features/widgets/counter.dart';
import 'package:flutter/material.dart';

import '../../../widgets/cart_item.dart';

class CartScreen extends StatelessWidget {
   CartScreen({super.key});
  
  final List<String>fruitName=["Red Apple","Original Banana","Avocado Bowl","Salmon","Red Apple","Original Banana","Avocado Bowl","Salmon"];
  final List<String>fruitImage=[
    AppAssets.appleImage,
    AppAssets.bananaImage,
    AppAssets.avocadoImage,
    AppAssets.salmonImage,
    AppAssets.appleImage,
    AppAssets.bananaImage,
    AppAssets.avocadoImage,
    AppAssets.salmonImage
  ];
  final List<String>price=[r"$4,99",r"$5,99",r"$24",r"$50",r"$4,99",r"$5,99",r"$24",r"$50"];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        centerTitle: true,
        title: Text(
          'Cart',
          style: AppTextStyles.kText24Primary,
        ),
      ),
      body:  Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: fruitName.length,
              itemBuilder: (context,index)=>
                  CartItem(
                      title: fruitName[index],
                      img: fruitImage[index],
                      price: price[index]
                  ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: AppButton(
              text: "Check Out",
              onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                    builder: (context) => OrdersScreen()
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}



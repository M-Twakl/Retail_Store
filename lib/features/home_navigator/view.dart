
import 'package:first_iti_project/core/helpers/app_colors.dart';
import 'package:first_iti_project/features/home_navigator/screens/account/profile_view.dart';
import 'package:first_iti_project/features/home_navigator/screens/cart/cart_view.dart';
import 'package:first_iti_project/features/home_navigator/screens/categories/categories_view.dart';
import 'package:first_iti_project/features/home_navigator/screens/home_page/home_view.dart';
import 'package:first_iti_project/features/home_navigator/screens/orders/orders_view.dart';
import 'package:flutter/material.dart';

class HomeVav extends StatefulWidget {
  const HomeVav({super.key});

  @override
  State<HomeVav> createState() => _HomeVavState();
}

class _HomeVavState extends State<HomeVav> {

  int currentIndex= 0;
  List<Widget>screens =[
    HomeScreen(),
    CategoriesScreen(),
    CartScreen(),
    OrdersScreen(),
    ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      bottomNavigationBar: BottomNavigationBar(
        ///============rebuild===============
        currentIndex: currentIndex,
          onTap: (value){
          setState(() {
            currentIndex=value;
          });
          },
          ///==================================================
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 16,
          unselectedFontSize: 12,
          selectedItemColor: AppColors.primaryColor,
          unselectedItemColor: AppColors.brownText,
          elevation: 0,
          backgroundColor: Colors.transparent,
          ///=========================items===========================
          items: [
            BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: "Shop"
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: "Explore"
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart),
                label: "Cart"
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.featured_play_list_outlined),
                label: "Orders"
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Account"
            ),
          ]
      ),
      body: screens[currentIndex],
    );
  }
}

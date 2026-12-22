import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../cart/presentation/cubit/cart_state.dart';
import '../../../cart/presentation/pages/cart_screen.dart';
import '../../../catalog/domain/entities/product_entity.dart';
import '../../../catalog/presentation/pages/categories_screen.dart';
import '../../../catalog/presentation/pages/home_screen.dart';
import '../../../orders/presentation/pages/orders_screen.dart';
import '../../../profile/presentation/pages/profile_screen.dart';

class HomeNavigatorScreen extends StatefulWidget {
  const HomeNavigatorScreen({super.key});

  @override
  State<HomeNavigatorScreen> createState() => _HomeNavigatorScreenState();
}

class _HomeNavigatorScreenState extends State<HomeNavigatorScreen> {
  int _currentIndex = 0;

  void _addToCart(ProductEntity product, int quantity) {
    final authState = context.read<AuthCubit>().state;
    final userId = authState is AuthAuthenticated ? authState.user.id : 0;
    context.read<CartCubit>().addItem(
          product,
          quantity: quantity,
          userId: userId,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final screens = [
      HomeScreen(
        onSeeAllCategories: () => setState(() => _currentIndex = 1),
        onAddToCart: _addToCart,
      ),
      CategoriesScreen(onAddToCart: _addToCart),
      CartScreen(onOrderPlaced: () => setState(() => _currentIndex = 3)),
      const OrdersScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: screens),
      bottomNavigationBar: BlocBuilder<CartCubit, CartState>(
        builder: (context, cartState) {
          return BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (value) => setState(() => _currentIndex = value),
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home_filled),
                label: l10n.tr('shop'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.search),
                label: l10n.tr('explore'),
              ),
              BottomNavigationBarItem(
                icon: Badge(
                  isLabelVisible: cartState.totalCount > 0,
                  backgroundColor: AppColors.primaryColor,
                  label: Text('${cartState.totalCount}'),
                  child: const Icon(Icons.shopping_cart),
                ),
                label: l10n.tr('cart'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.featured_play_list_outlined),
                label: l10n.tr('orders'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.person),
                label: l10n.tr('account'),
              ),
            ],
          );
        },
      ),
    );
  }
}

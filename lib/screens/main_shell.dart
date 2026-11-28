import 'package:flutter/material.dart';
import '../state/store_controller.dart';
import '../theme/app_theme.dart';
import 'cart_screen.dart';
import 'home_screen.dart';
import 'orders_screen.dart';
import 'saved_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  void _selectTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomeScreen(
            onOpenCartTab: () => _selectTab(2),
          ),
          SavedScreen(
            onBrowseShop: () => _selectTab(0),
          ),
          CartScreen(
            onBrowseShop: () => _selectTab(0),
            onOrderCompleted: () => _selectTab(3),
          ),
          OrdersScreen(
            onBrowseShop: () => _selectTab(0),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront_rounded),
            label: 'Shop',
          ),
          NavigationDestination(
            icon: Badge.count(
              count: store.savedCount,
              isLabelVisible: store.savedCount > 0,
              backgroundColor: AppColors.ink,
              child: const Icon(Icons.favorite_outline_rounded),
            ),
            selectedIcon: Badge.count(
              count: store.savedCount,
              isLabelVisible: store.savedCount > 0,
              backgroundColor: AppColors.ink,
              child: const Icon(Icons.favorite_rounded),
            ),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Badge.count(
              count: store.cartItemCount,
              isLabelVisible: store.cartItemCount > 0,
              backgroundColor: AppColors.accent,
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            selectedIcon: Badge.count(
              count: store.cartItemCount,
              isLabelVisible: store.cartItemCount > 0,
              backgroundColor: AppColors.accent,
              child: const Icon(Icons.shopping_bag_rounded),
            ),
            label: 'Bag',
          ),
          NavigationDestination(
            icon: Badge.count(
              count: store.orderCount,
              isLabelVisible: store.orderCount > 0,
              backgroundColor: AppColors.ink,
              child: const Icon(Icons.inventory_2_outlined),
            ),
            selectedIcon: Badge.count(
              count: store.orderCount,
              isLabelVisible: store.orderCount > 0,
              backgroundColor: AppColors.ink,
              child: const Icon(Icons.inventory_2_rounded),
            ),
            label: 'Orders',
          ),
        ],
      ),
    );
  }
}

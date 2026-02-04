import 'package:flutter/material.dart';

// Replace with your real screens
import 'package:nearbuy/features/home/screens/home_screen.dart';
import 'package:nearbuy/features/favorites/screens/favorites_screen.dart';
import 'package:nearbuy/features/ads/screens/my_ads_screen.dart';
import 'package:nearbuy/features/home/widgets/custom_nav_bar.dart';

import 'package:nearbuy/features/profile/screens/profile_screen.dart';

/// Global notifier (stateless navigation)
ValueNotifier<int> mainScreenNotifier = ValueNotifier(0);

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  static const List<Widget> _screens = [
    HomeScreen(),
    FavoritesScreen(),
    MyAdsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Screen switcher
          ValueListenableBuilder<int>(
            valueListenable: mainScreenNotifier,
            builder: (context, index, _) {
              return _screens[index];
            },
          ),

          /// Bottom navigation
          const CustomNavBar(),
        ],
      ),
    );
  }
}

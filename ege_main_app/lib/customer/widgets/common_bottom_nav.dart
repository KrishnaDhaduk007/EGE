import 'package:ege_main_app/customer/mobile/screens/home/home_responsive.dart';
import 'package:ege_main_app/customer/mobile/screens/profile/mobile_profile_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/search/search_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/subscription/subscription_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/wishlish/favorite_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:flutter/material.dart';

class CommonBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CommonBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.buttonColor,
      unselectedItemColor: AppColors.blueLightGray,
      showUnselectedLabels: true,
      elevation: 0,
      backgroundColor: AppColors.backGroundColor,
      items: [
        BottomNavigationBarItem(
          icon: getSvgImage("home.svg"),
          activeIcon: getSvgImage("home_image.svg"),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage("Search.svg"),
          activeIcon: getSvgImage("Search.svg", color: AppColors.buttonColor),
          label: 'Search',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage("wishlist.svg"),
          activeIcon: getSvgImage("wishlist_image.svg"),
          label: 'Wishlist',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage("subscription.svg"),
          activeIcon: getSvgImage("subscription_image.svg"),
          label: 'Subscription',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage("profile.svg"),
          activeIcon: getSvgImage("profile_image.svg"),
          label: 'Profile',
        ),
      ],
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

   List<Widget> _pages = [];

  void _onNavTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {

    if(_pages.isEmpty){
      _pages = [
        HomeResponsive(),
        SearchScreen(),
        FavoriteScreen(),
        SubscriptionScreen(),
        MobileProfileScreen(),
      ];
    }
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: _pages[_selectedIndex],
      bottomNavigationBar: CommonBottomNav(
        currentIndex: _selectedIndex,
        onTap: _onNavTapped,
      ),
    );
  }
}

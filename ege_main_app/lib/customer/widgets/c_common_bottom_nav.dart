import 'package:ege_main_app/customer/mobile/screens/category/c_category_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/home/home_responsive.dart';
import 'package:ege_main_app/customer/mobile/screens/profile/mobile_profile_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/search/search_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/subscription/subscription_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/wishlish/c_wishlist_screen.dart';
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
      selectedItemColor: AppColors.pinkMagenta,
      unselectedItemColor: AppColors.pinkMagentaUnSelectedText,
      showUnselectedLabels: true,
      elevation: 0,
      backgroundColor: AppColors.backGroundColor,
      items: [
        BottomNavigationBarItem(
          icon: getSvgImage("home_image.svg",color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage("home_image.svg",color: AppColors.pinkMagenta),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage("search-normal.svg",color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage("search-normal.svg", color: AppColors.pinkMagenta),
          label: 'Search',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage("category-normal.svg",color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage("category-normal.svg",color: AppColors.pinkMagenta),
          label: 'Category',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage("card-normal.svg",color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage("card-normal.svg",color: AppColors.pinkMagenta),
          label: 'Subscription',
        ),

        BottomNavigationBarItem(
          icon: getSvgImage("heart-normal.svg",color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage("heart-normal.svg",color: AppColors.pinkMagenta),
          label: 'Wishlist',
        ),
      ],
    );
  }
}

class CMainScreen extends StatefulWidget {
  const CMainScreen({super.key});

  @override
  _CMainScreenState createState() => _CMainScreenState();
}

class _CMainScreenState extends State<CMainScreen> {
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
        CCategoryScreen(),
        CSubscriptionScreen(),
        CWishlistScreen(),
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

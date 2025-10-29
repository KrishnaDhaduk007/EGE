import 'package:ege_main_app/customer/mobile/screens/category/c_category_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/home/home_responsive.dart';
import 'package:ege_main_app/customer/mobile/screens/profile/mobile_profile_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/search/search_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/subscription/subscription_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/wishlish/c_wishlist_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/wishlish/favorite_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/utils/images.dart';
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
          icon: getSvgImage(ImagePath.homeImage,color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage(ImagePath.homeImage,color: AppColors.pinkMagenta),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage(ImagePath.searchNormal,color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage(ImagePath.searchNormal, color: AppColors.pinkMagenta),
          label: 'Search',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage(ImagePath.categoryNormal,color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage(ImagePath.categoryNormal,color: AppColors.pinkMagenta),
          label: 'Category',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage(ImagePath.cardNormal,color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage(ImagePath.cardNormal,color: AppColors.pinkMagenta),
          label: 'Subscription',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage(ImagePath.heartNormal,color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage(ImagePath.heartNormal,color: AppColors.pinkMagenta),
          label: 'Wishlist',
        ),
      ],
    );
  }
}

class CustomerMainScreen extends StatefulWidget {
  const CustomerMainScreen({super.key});

  @override
  _CustomerMainScreenState createState() => _CustomerMainScreenState();
}

class _CustomerMainScreenState extends State<CustomerMainScreen> {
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

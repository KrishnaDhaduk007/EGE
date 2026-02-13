import 'package:ege_main_app/customer/mobile/screens/category/customer_mobile_category_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/home/customer_mobile_home_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/home/home_responsive.dart';
import 'package:ege_main_app/customer/mobile/screens/search/customer_mobile_search_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/subscription/customer_mobile_subscription_screen.dart';
import 'package:ege_main_app/customer/mobile/screens/wishlish/customer_mobile_wishlist_screen.dart';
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
          icon: getSvgImage(ImagePath.homeImageSvg,color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage(ImagePath.homeImageSvg,color: AppColors.pinkMagenta),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage(ImagePath.searchNormalSvg,color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage(ImagePath.searchNormalSvg, color: AppColors.pinkMagenta),
          label: 'Search',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage(ImagePath.categoryNormalSvg,color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage(ImagePath.categoryNormalSvg,color: AppColors.pinkMagenta),
          label: 'Category',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage(ImagePath.cardNormalSvg,color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage(ImagePath.cardNormalSvg,color: AppColors.pinkMagenta),
          label: 'Subscription',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage(ImagePath.heartNormalSvg,color: AppColors.pinkMagentaUnSelectedText),
          activeIcon: getSvgImage(ImagePath.heartNormalSvg,color: AppColors.pinkMagenta),
          label: 'Wishlist',
        ),
      ],
    );
  }
}

class CustomerMainScreen extends StatefulWidget {
  const CustomerMainScreen({super.key});

  @override
  CustomerMainScreenState createState() => CustomerMainScreenState();
}

class CustomerMainScreenState extends State<CustomerMainScreen> {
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
        // HomeResponsive(),
        CustomerMobileHomeScreen(),
        CustomerMobileSearchScreen(),
        CustomerMobileCategoryScreen(),
        CustomerMobileSubscriptionScreen(),
        CustomerMobileWishlistScreen(),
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

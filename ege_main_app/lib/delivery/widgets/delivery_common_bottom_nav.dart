import 'package:ege_main_app/delivery/screen/delivery/delivery_screen.dart';
import 'package:ege_main_app/delivery/screen/earnings/delivery_earnings_screen.dart';
import 'package:ege_main_app/delivery/screen/home/delivery_home_screen.dart';
import 'package:ege_main_app/delivery/screen/profile/delivery_profile_screen.dart';
import 'package:ege_main_app/delivery/screen/vehicle/d_vehicle_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:flutter/material.dart';

class DeliveryCommonBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const DeliveryCommonBottomNav({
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
      unselectedItemColor: AppColors.blueLightGray,
      showUnselectedLabels: true,
      elevation: 0,
      backgroundColor: AppColors.backGroundColor,
      items: [
        BottomNavigationBarItem(
          icon: getSvgImage("home.svg"),
          activeIcon: getSvgImage("home_image.svg",color: AppColors.pinkMagenta),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage("bag.svg", color: AppColors.blueLightGray),
          activeIcon: getSvgImage("delivery_bag.svg", color: AppColors.pinkMagenta),
          label: 'Delivery',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage("wallet_gray.svg"),
          activeIcon: getSvgImage("wallet_image.svg",color: AppColors.pinkMagenta),
          label: 'Earnings',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage("car.svg"),
          activeIcon: getSvgImage("car_image.svg",color: AppColors.pinkMagenta),
          label: 'Vehicle',
        ),
        BottomNavigationBarItem(
          icon: getSvgImage("profile.svg"),
          activeIcon: getSvgImage("profile_image.svg",color: AppColors.pinkMagenta),
          label: 'Profile',
        ),
      ],
    );
  }
}

class DeliveryMainScreen extends StatefulWidget {
  const DeliveryMainScreen({super.key});

  @override
  _DeliveryMainScreenState createState() => _DeliveryMainScreenState();
}

class _DeliveryMainScreenState extends State<DeliveryMainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    DeliveryHomeScreen(),
    DeliveryScreen(),
    DeliveryEarningsScreen(),
    DeliveryVehicleScreen(),
    DeliveryProfileScreen(),
  ];

  void _onNavTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: _pages[_selectedIndex],
      bottomNavigationBar: DeliveryCommonBottomNav(
        currentIndex: _selectedIndex,
        onTap: _onNavTapped,
      ),
    );
  }
}

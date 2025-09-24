import 'package:ege_main_app/customer/mobile/screens/login/mobile_login_screen_1.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/order_detail_invoice_screen.dart';
import 'package:ege_main_app/customer/web/screen/invoice/c_web_invoice_screen.dart';
import 'package:ege_main_app/customer/web/screen/order/c_web_order_details_screen.dart';
import 'package:ege_main_app/customer/web/screen/profile/c_web_profile_screen.dart';
import 'package:ege_main_app/customer/web/screen/subscription/c_web_subscription_screen.dart';
import 'package:ege_main_app/customer/web/screen/wishlist/c_web_wishlist_bag_screen.dart';
import 'package:ege_main_app/customer/web/screen/wishlist/c_web_wishlist_screen.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/c_web_home_screen.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/c_web_map.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/carbon_impact/c_web_carbon_impact_screen.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/store/c_web_store_screen.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/transaction/c_web_transaction_screen.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../web/screen/order/c_web_order_screen.dart';
import '../../../web/screen/setting/c_web_setting_screen.dart';
import 'login_web.dart';

class LoginResponsive extends StatelessWidget {
  const LoginResponsive({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      // desktop: (context) => const WebUpdatedHomeScreen(),
      // desktop: (context) => const CWebStoreScreen(),
      // desktop: (context) => const CWishlistBagScreen(),
      // desktop: (context) => const MyOrderScreen(),
      // desktop: (context) =>  TransactionScreen(),
      // desktop: (context) =>  CWebTransactionScreen(),
      // desktop: (context) => const CWebMyOrderDetailsScreen(),

      mobile: (context) => const MobileLoginScreen1(),
      // desktop: (context) => const WebUpdatedHomeScreen(),
      // desktop: (context) => const CWebCarbonImpactScreen(),
      // desktop: (context) => const CWebMyOrderScreen(),
      // desktop: (context) => const CWebSettingScreen(),
      // desktop: (context) =>  CWebTransactionScreen(),
      // desktop: (context) =>  CWebMap(),
      desktop: (context) =>  CWebProfileScreen(),
      // desktop: (context) => const CWebSubscriptionScreen(),
      // desktop: (context) => const CWebMyOrderDetailsScreen(),
      // desktop: (context) => const  (),//pen
      // desktop: (context) => const CWebWishlistScreen(),
      tablet: (context) => const LoginWeb(),
      // desktop: (context) => const LoginWeb(),
      // tablet: (context) => const LoginWeb(),
    );
  }
}

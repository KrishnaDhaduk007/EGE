import 'package:ege_main_app/customer/mobile/screens/login/mobile_login_screen_1.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/customer_web_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../web_updated/screens/screens/store/c_web_store_screen.dart';
import 'login_web.dart';

class LoginResponsive extends StatelessWidget {
  const LoginResponsive({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (context) => const MobileLoginScreen1(),
      desktop: (context) =>  CustomerWebHomeScreen(),
      // desktop: (context) =>  LoginWeb(),
      tablet: (context) => const LoginWeb(),
    );
  }
}

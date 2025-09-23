import 'package:ege_main_app/customer/mobile/screens/sign_up/mobile_sign_up_screen_1.dart';
import 'package:ege_main_app/customer/mobile/screens/sign_up/sign_up_web_screen.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

class SignUpResponsive extends StatelessWidget {
  const SignUpResponsive({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (context) => const MobileSignUpScreen1(),
      desktop: (context) => const SignUpWebScreen(),
      tablet: (context) => const SignUpWebScreen(),
    );
  }
}

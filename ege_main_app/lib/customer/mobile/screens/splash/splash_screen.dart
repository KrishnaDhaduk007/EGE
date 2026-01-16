import 'package:ege_main_app/config/app_config.dart';
import 'package:ege_main_app/customer/mobile/screens/login/mobile_login_screen_1.dart';
import 'package:ege_main_app/customer/mobile/screens/onboarding/onboarding_screen.dart';
import 'package:ege_main_app/customer/widgets/c_common_bottom_nav.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    if (AppConfig.appFlavor == AppFlavor.delivery) {
      _handleLocationPermission();
    }
    _navigateToLogin();
  }

  Future<void> _handleLocationPermission() async {
    Position? position = await Constant().handleLocationPermission(
      permissionDeniedMessage: AppTexts.locationPermissionIsRequiredForLoginToProvideBetterService,
      locationDisabledMessage: AppTexts.pleasEnableLocationServicesToContinueWithLogin,
    );
    print("position==$position");
  }

  // void _navigateToLogin() async {
  //   await Future.delayed(const Duration(seconds: 5));
  //
  //   OnbAppConfig.appFlavor == AppFlavor.delivery ? Get.to(MobileLoginScreen1()) : Get.to(oardingScreen());
  // }

  void _navigateToLogin() async {
    await Future.delayed(const Duration(seconds: 5));
    try {
      if (AppConfig.appFlavor == AppFlavor.delivery) {
        Get.to(() => MobileLoginScreen1());
      } else {
        if(AppConfig.appFlavor == AppFlavor.customer) {
        // if(GetStorageData().getLoginData() ==null) {
          Get.to(() => OnboardingScreen());
        }else{
          Get.to(() => CustomerMainScreen());
        }
      }
    } catch (e, stack) {
      debugPrint('Navigation error: $e');
      debugPrint('$stack');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: Center(
        child: getSvgImage(ImagePath.appLogoPinkMagentaSvg, height: 80, width: 80),
      ),
    );
  }
}

import 'package:ege_main_app/delivery/screen/home/delivery_home_screen.dart';
import 'package:ege_main_app/delivery/controller/home/delivery_home_controller.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';

class AvailabilityToggleScreen extends StatefulWidget {
  const AvailabilityToggleScreen({super.key});

  @override
  State<AvailabilityToggleScreen> createState() => _AvailabilityToggleScreenState();
}

class _AvailabilityToggleScreenState extends State<AvailabilityToggleScreen> {
  RxBool rxValue = false.obs;
  final DeliveryHomeController dHomeController = Get.put(DeliveryHomeController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: Padding(
        padding: AppDimensions.paddingHorizontalXMedium,
        child: Stack(
          children: [
            Center(
              child: Column(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Spacing.height(150.h),
                  // getAssetImage("delivery_image.png", height: 150.h, width: 150.w),
                  getSvgImage("delivery_image.svg", height: 150.h, width: 150.w),
                  CommonText(
                    textAlign: TextAlign.center,
                    text: "Before goes in let turn \non Availability",//'Password Updated!',
                    fontSize: AppDimensions.fontXLarge,
                    color: AppColors.buttonColor,
                    fontWeight: AppFontWeights.bold,
                  ),
                  Spacing.height(8),
                  CommonText(
                    text: 'For assigning delivery to you, Turn on Availability..',
                    textAlign: TextAlign.center,
                    fontSize: AppDimensions.fontMedium,
                    color: AppColors.blueLightGray,
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: CommonButton(
                  width: double.infinity,
                  text: 'Turn on Availability',
                  rightIcon: Padding(
                    padding: EdgeInsets.only(left: 40.w),
                    child: Obx(() => FlutterSwitch(
                          value: rxValue.value,
                          onToggle: (val) {
                            rxValue.value = val;
                            dHomeController.toggleAvailability(val);
                            Get.offAll(DeliveryHomeScreen());
                          },
                          activeColor: AppColors.successActionGreen,
                          inactiveColor: AppColors.lightGray,
                          toggleColor: AppColors.backGroundColor,
                          width: 46.0.w,
                          height: 26.0.h,
                          toggleSize: 24.0,
                          borderRadius: 30.0,
                          padding: 2.0,
                          showOnOff: false,
                        )),
                  ),
                  onPressed: () {
                    dHomeController.toggleAvailability(rxValue.value);
                    Get.offAll(DeliveryHomeScreen());
                  }),
            ),
          ],
        ),
      ),
    );
  }
}

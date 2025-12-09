import 'package:ege_main_app/customer/controller/login/login_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/forgot_password/enter_new_password_screen.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  // bool isEmailSelected = true;
  LoginController loginController = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: Get.back,
          child: Icon(Icons.arrow_back,color: AppColors.buttonColor),
        ),
        showGradient: true,
        title: "",
        actions: [],
      ),
      body: Padding(
        padding: AppDimensions.paddingHorizontalXMedium,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Spacing.height(20),
            CommonText(
              text: AppTexts.forgotPassword,
              fontSize: AppDimensions.fontXLarge,
              fontWeight: FontWeight.bold,
            ),
            Spacing.height(10),
            CommonText(
              text: AppTexts.donTWorrySelectContact,
              fontSize: AppDimensions.fontMedium,
              color: AppColors.blueLightGray,
            ),
            Spacing.height(40),
            Column(
              children: List.generate(
                loginController.data.length,
                (index) {
                  return Padding(
                    padding: AppDimensions.paddingBottomMedium,
                    child: Obx(
                      () {
                        return InkWell(
                          splashColor: Colors.transparent,
                          onTap: () {
                            loginController.isEmailSelected.value = index;
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: loginController.isEmailSelected.value == index ? AppColors.pinkMagenta : AppColors.transparent,
                              borderRadius: BorderRadius.circular(15.r),
                              border: Border.all(
                                color: loginController.isEmailSelected.value == index ? Colors.orange : Colors.grey[300]!,
                                width: 1,
                              ),
                            ),
                            child: Padding(
                              padding: AppDimensions.paddingAllMedium,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: AppDimensions.paddingAllSmall,
                                        decoration: BoxDecoration(
                                          color: loginController.isEmailSelected.value == index ? AppColors.buttonColor : AppColors.lightXGray,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Padding(
                                          padding:EdgeInsets.all(4.0.r),
                                          child: getSvgImage(index == 0 ? "mail.svg" : "call.svg",color:loginController.isEmailSelected.value == index ?AppColors.backGroundColor : AppColors.buttonColor ),
                                        ),
                                        // Icon(
                                        //   index == 0 ? Icons.email_outlined : Icons.call,
                                        //   color: loginController.isEmailSelected.value == index ?AppColors.backGroundColor : AppColors.buttonColor,
                                        //   size: AppDimensions.iconSmall,
                                        // ),
                                      ),
                                      Spacing.height(16),
                                      CommonText(
                                        text: "${loginController.data[index]["title"]}",
                                        color: loginController.isEmailSelected.value == index ? AppColors.backGroundColor : AppColors.buttonColor,
                                        fontWeight: AppFontWeights.bold,
                                      ),
                                      CommonText(
                                        text: "${loginController.data[index]["subTitle"]}",
                                        fontSize: AppDimensions.fontSmall,
                                        color: loginController.isEmailSelected.value == index ? AppColors.backGroundColor : AppColors.blueLightGray,
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  Container(
                                    width: 24, // Diameter of the circle
                                    height: 24,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: loginController.isEmailSelected.value == index ? AppColors.buttonColor : Colors.transparent,
                                      border: Border.all(
                                        color: loginController.isEmailSelected.value == index
                                            ? Colors.transparent
                                            : AppColors.lightGray, // Your custom border color
                                        width: 1.3, // Border thickness
                                      ),
                                    ),
                                    child: Center(
                                      child: Icon(
                                        Icons.check,
                                        color: AppColors.backGroundColor,
                                        size: AppDimensions.iconSmall,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            const Spacer(),
            CommonButton(
                width: double.infinity,
                text: AppTexts.confirm,
                onPressed: () {
                  Get.to(EnterNewPasswordScreen());
                }),
            Spacing.height(20),
          ],
        ),
      ),
    );
  }
}

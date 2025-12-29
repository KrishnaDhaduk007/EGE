import 'package:ege_main_app/customer/controller/login/login_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/forgot_password/customer_mobile_enter_new_password_screen.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileForgotPasswordScreen extends StatefulWidget {
  const CustomerMobileForgotPasswordScreen({super.key});

  @override
  State<CustomerMobileForgotPasswordScreen> createState() => _CustomerMobileForgotPasswordScreenState();
}

class _CustomerMobileForgotPasswordScreenState extends State<CustomerMobileForgotPasswordScreen> {
  LoginController loginController = Get.put(LoginController());
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
          leading: InkWell(
            splashColor: Colors.transparent,
            onTap: Get.back,
            child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
          ),
          showGradient: true,
          title: "",
          actions: []),
      body: Padding(
        padding: AppDimensions.paddingHorizontalXMedium,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacing.height(20),
              CommonText(text: AppTexts.forgotPassword, fontSize: AppDimensions.fontXLarge, fontWeight: FontWeight.bold),
              Spacing.height(10),
              CommonText(text: AppTexts.donTWorrySelectContact, fontSize: AppDimensions.fontMedium, color: AppColors.blueLightGray),
              Spacing.height(40),
              CustomTextField(
                controller: loginController.mobileController,
                hintText: AppTexts.mobileNumber,
                videoScreen: false,
                prefixIcon: Icons.phone_outlined,
                prefixIconColor: AppColors.blueLightGray,
                focusedPrefixIconColor: AppColors.buttonColor,
                focusedBorderColor: AppColors.pinkMagenta,
                // fillColor: AppColors.gray,
                // fillColorCheck: true,
                keyboardType: TextInputType.phone,
                validator: validateMobile,
              ),
              const Spacer(),
              Obx(() {
                return CommonButton(
                    width: double.infinity,
                    text: AppTexts.confirm,
                    isLoading: loginController.isForgotPasswordLoading.value,
                    onPressed: () {
                      if (_formKey.currentState?.validate() ?? false) {
                        loginController.forgotPassword(loginController.mobileController.text.trim(),context);
                      }
                      // Get.to(EnterNewPasswordScreen());
                    });
              }),
              Spacing.height(30),
            ],
          ),
        ),
      ),
    );
  }
}
// Column(
//   children: List.generate(
//     loginController.data.length,
//     (index) {
//       return Padding(
//         padding: AppDimensions.paddingBottomMedium,
//         child: Obx(
//           () {
//             return InkWell(
//               splashColor: Colors.transparent,
//               onTap: () {
//                 loginController.isEmailSelected.value = index;
//               },
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: loginController.isEmailSelected.value == index ? AppColors.pinkMagenta : AppColors.transparent,
//                   borderRadius: BorderRadius.circular(15.r),
//                   border: Border.all(color: loginController.isEmailSelected.value == index ? Colors.orange : Colors.grey[300]!, width: 1.w),
//                 ),
//                 child: Padding(
//                   padding: AppDimensions.paddingAllMedium,
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Container(
//                             padding: AppDimensions.paddingAllSmall,
//                             decoration: BoxDecoration(
//                               color: loginController.isEmailSelected.value == index ? AppColors.buttonColor : AppColors.lightXGray,
//                               shape: BoxShape.circle,
//                             ),
//                             child: Padding(
//                               padding: EdgeInsets.all(4.0.r),
//                               child: getSvgImage(index == 0 ? "mail.svg" : "call.svg", color: loginController.isEmailSelected.value == index ? AppColors.backGroundColor : AppColors.buttonColor),
//                             ),
//                             // Icon(
//                             //   index == 0 ? Icons.email_outlined : Icons.call,
//                             //   color: loginController.isEmailSelected.value == index ?AppColors.backGroundColor : AppColors.buttonColor,
//                             //   size: AppDimensions.iconSmall,
//                             // ),
//                           ),
//                           Spacing.height(16),
//                           CommonText(
//                             text: "${loginController.data[index]["title"]}",
//                             color: loginController.isEmailSelected.value == index ? AppColors.backGroundColor : AppColors.buttonColor,
//                             fontWeight: AppFontWeights.bold,
//                           ),
//                           CommonText(
//                             text: "${loginController.data[index]["subTitle"]}",
//                             fontSize: AppDimensions.fontSmall,
//                             color: loginController.isEmailSelected.value == index ? AppColors.backGroundColor : AppColors.blueLightGray,
//                           ),
//                         ],
//                       ),
//                       Spacer(),
//                       Container(
//                         width: 24, // Diameter of the circle
//                         height: 24,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: loginController.isEmailSelected.value == index ? AppColors.buttonColor : Colors.transparent,
//                           border: Border.all(
//                             color: loginController.isEmailSelected.value == index ? Colors.transparent : AppColors.lightGray, // Your custom border color
//                             width: 1.3, // Border thickness
//                           ),
//                         ),
//                         child: Center(
//                           child: Icon(
//                             Icons.check,
//                             color: AppColors.backGroundColor,
//                             size: AppDimensions.iconSmall,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       );
//     },
//   ),
// ),
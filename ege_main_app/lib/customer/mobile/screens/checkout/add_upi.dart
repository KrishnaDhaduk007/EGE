import 'package:ege_main_app/customer/controller/check_out/check_out_controller.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AddUpiScreen extends StatefulWidget {
  const AddUpiScreen({super.key});

  @override
  State<AddUpiScreen> createState() => _AddUpiScreenState();
}

class _AddUpiScreenState extends State<AddUpiScreen> {
  final CheckOutController checkOutController = Get.put(CheckOutController());
  @override
  void initState() {
    // TODO: implement initState
    checkOutController.upiNameController.text = "random123@upi";
    checkOutController.verifyUPICheck.value = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        // leading: getSvgImage("app_bar_logo.svg"),
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [],
        title: AppTexts.addUpi,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: AppDimensions.paddingAllXMedium,
              child: Column(
                children: [
                  Spacing.height(15),
                  CustomTextField(
                    controller: checkOutController.upiNameController,
                    hintText: '',
                    prefixIconColor: AppColors.blueLightGray,
                    suffixIconWidget: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: getSvgImage("upi.svg"),
                    ),
                    focusedPrefixIconColor: AppColors.buttonColor,
                    keyboardType: TextInputType.emailAddress,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Obx(
              () {
                return Container(
                  // height: 50,
                  padding: AppDimensions.paddingAllLarge,
                  color: AppColors.backGroundColor,
                  width: double.infinity,
                  child: CommonButton(
                    width: double.infinity,
                    text: checkOutController.upiCheck.value == true
                        ? AppTexts.wrongUPI
                        : checkOutController.verifyUPICheck.value == true
                            ? AppTexts.uPIVerified
                            : AppTexts.verifyUPI,
                    fontSize: 13,
                    backgroundColor: checkOutController.upiCheck.value == true
                        ? AppColors.errorOrangeRed
                        : checkOutController.verifyUPICheck.value == true
                            ? AppColors.pinkMagenta
                            : AppColors.pinkMagenta,
                    icon: checkOutController.upiCheck.value == true
                        ? getSvgImage(ImagePath.checkbox)
                        : checkOutController.verifyUPICheck.value == true
                            ? Icon(
                                Icons.check_circle,
                                color: AppColors.backGroundColor,
                                size: 22.sp,
                              )
                            : SizedBox(),
                    onPressed: () {
                      if (checkOutController.verifyUPICheck.value == true) {
                        checkOutController.upiCheck.value = true;
                      } else {
                        checkOutController.verifyUPICheck.value = true;
                      }
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

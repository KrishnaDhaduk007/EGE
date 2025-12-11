import 'package:flutter/material.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../utils/colors.dart';
import '../../utils/constant.dart';
import '../../utils/images.dart';
import '../controller/home/home_controller.dart';
import 'common_button_widget.dart';
import 'common_text.dart';
import 'constant_widget.dart';

class CommonWebFooter extends StatelessWidget {
  CommonWebFooter({super.key, this.controller, this.focusNode, this.padding, this.onSubmit});
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final EdgeInsetsGeometry? padding;
  final HomeController homeController = Get.put(HomeController());
  final void Function()? onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // color: AppColors.pinkMagenta,
        image: DecorationImage(
          image: AssetImage("assets/images/footer_bg.png"),
          // fit: BoxFit.cover,
          alignment: Alignment.center,
        ),
      ),
      padding: padding ??
          EdgeInsets.symmetric(horizontal: AppDimensions.paddingXLarge40, vertical: AppDimensions.paddingSmall + 2,),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Get.width * 0.13),

        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          getSvgImage(
                            ImagePath.appLogoGreenMagentaSvg,
                            height: 44.h,
                            width: 4.w,
                          ),
                          Spacing.width(10),
                          CommonText(
                            text: 'EGE',
                            fontSize: AppDimensions.fontXLarge - 2.0,
                            fontWeight: AppFontWeights.bold,
                            color: AppColors.buttonColor,
                          )
                        ],
                      ),
                      Spacing.height(22),
                      _buildFooterLink('Were also active on social media!\nFollow us for engaging industry updates.'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: 'Quick Links',
                        fontSize: AppDimensions.fontLarge - 2.0,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.buttonColor,
                      ),
                      Spacing.height(22),
                      _buildFooterLink('Home'),
                      _buildFooterLink('About'),
                      _buildFooterLink('Services'),
                      _buildFooterLink('Contact'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: 'Contact Info',
                        fontSize: AppDimensions.fontLarge - 2.0,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.buttonColor,
                      ),
                      Spacing.height(22),
                      _buildFooterLink('2464 Royal Ln, Mesa, NJ'),
                      _buildFooterLink('(629) 555-0129'),
                      _buildFooterLink('tanya.hill@example.com'),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: 'More',
                        fontSize: AppDimensions.fontLarge - 2.0,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.buttonColor,
                      ),
                      Spacing.height(22),
                      Container(
                        height: 60.h,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.lightGray),
                          borderRadius: BorderRadius.circular(55.r),
                        ),
                        child: TextField(
                          controller: controller,
                          focusNode: focusNode,
                          decoration: InputDecoration(
                            hintText: 'Email',
                            hintStyle: TextStyle(
                              color: AppColors.blueGrey,
                              fontSize: AppDimensions.fontXMedium,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: AppDimensions.paddingMedium - 4,
                                vertical: AppDimensions.paddingMedium - 3),
                          ),
                          textInputAction: TextInputAction.search,
                        ),
                      ),
                      Spacing.height(14),
                      CommonButton(
                          textColor: AppColors.backGroundColor,
                          padding: EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingXLarge40 - 5,
                          ),
                          backgroundColor: AppColors.buttonColor,
                          fontSize: AppDimensions.fontXMedium,
                          text: 'Submit',
                          onPressed: onSubmit ??() {
                            Get.back();
                          }),
                    ],
                  ),
                ),
              ],
            ),
            Spacing.height(50),
            Divider(
              color: AppColors.grayColorWild.withOpacity(0.40),
            ),
            Spacing.height(46),
            Row(
              children: [
                _buildFooterLink(
                    "© Copyright ${DateTime.now().year}, All Rights Reserved by EGE"),
                Spacer(),
                Row(
                  children:
                  List.generate(homeController.socialIcons.length, (index) {
                    final icon = homeController.socialIcons[index];
                    return Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            if (icon['url'] != null) {
                              launchURL(icon['url']);
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.all(icon["padding"]),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.grayColorWild),
                              shape: BoxShape.circle,
                            ),
                            child: getSvgImage(
                              icon["asset"],
                              color: AppColors.buttonColor,
                              height: icon["height"],
                            ),
                          ),
                        ),
                        if (index < homeController.socialIcons.length - 1)
                          Spacing.width(16),
                      ],
                    );
                  }),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}

Widget _buildFooterLink(String text) {
  return Padding(
    padding: EdgeInsets.only(bottom: 8),
    child: CommonText(
      text: text,
      fontSize: AppDimensions.fontXMedium,
      fontWeight: AppFontWeights.normal,
      color: AppColors.grayColorWild,
    ),
  );
}
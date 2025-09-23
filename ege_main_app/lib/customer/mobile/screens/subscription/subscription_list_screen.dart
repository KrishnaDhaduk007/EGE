import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SubscriptionListScreen extends StatefulWidget {
  const SubscriptionListScreen({super.key});

  @override
  State<SubscriptionListScreen> createState() => _SubscriptionListScreenState();
}

class _SubscriptionListScreenState extends State<SubscriptionListScreen> {
  // final HomeController homeController = Get.find();
  final SubscriptionController controller = Get.put(SubscriptionController());
  final HomeController homeController = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          child: Padding(
            padding: AppDimensions.paddingHorizontalXMedium,
            child: Column(
              children: [
                Spacing.height(20),
                Obx(
                  () {
                    return controller.planCheck.value == true
                        ? Container(
                            // margin: const EdgeInsets.all(16.0),
                            padding: EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 16.0.h),
                            decoration: BoxDecoration(
                              color: AppColors.buttonColor, // Dark blue-gray background
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                            child: Row(
                              children: [
                                // Icon
                                Container(
                                  padding: EdgeInsets.all(10.0.r),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.calendar_month,
                                    color:AppColors.backGroundColor,
                                    size: 20.0,
                                  ),
                                ),
                                Spacing.width(16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CommonText(
                                        text: "Weekly plan",
                                        color: AppColors.blueLightGray,
                                        fontSize: AppDimensions.fontMedium,
                                        fontWeight: AppFontWeights.medium,
                                      ),
                                      Spacing.height(4),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: '\$29.00',
                                              style: TextStyle(
                                                color: AppColors.backGroundColor,
                                                fontSize: AppDimensions.fontXMedium,
                                                fontWeight: AppFontWeights.semiBold,
                                              ),
                                            ),
                                            TextSpan(
                                              text: " per week",
                                              style: TextStyle(
                                                color: AppColors.backGroundColor,
                                                fontSize: AppDimensions.fontMedium,
                                                fontWeight: AppFontWeights.semiBold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Cancel button
                                TextButton(
                                  onPressed: () {
                                    controller.planCheck.value = false;
                                  },
                                  style: TextButton.styleFrom(
                                    backgroundColor: AppColors.backGroundColor,
                                    foregroundColor:AppColors.backGroundColor,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 6.w,
                                      vertical: 3.h,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6.r),
                                    ),
                                  ),
                                  child: CommonText(
                                    text: 'Cancel Plan',
                                    fontSize: AppDimensions.fontSmall,
                                    fontWeight: AppFontWeights.medium,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : SizedBox();
                  },
                ),
                Spacing.height(20),
                Row(
                  children: [
                    CommonText(
                      text: 'Vitamin A Deficiency',
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: FontWeight.bold,
                    ),
                    Spacer(),
                    getSvgImage("more.svg"),
                  ],
                ),
                Spacing.height(20),
                /// N. Hide
                // GridView.builder(
                //   shrinkWrap: true,
                //   physics: NeverScrollableScrollPhysics(),
                //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                //     crossAxisCount: 2,
                //     crossAxisSpacing: 25.w,
                //     mainAxisSpacing: 25.h,
                //     childAspectRatio: 0.63,
                //   ),
                //   itemCount: homeController.products.length,
                //   itemBuilder: (context, index) {
                //     return InkWell(
                //       onTap: () {
                //         Get.to(ProductDetailScreen());
                //       },
                //       /// N. Hide
                //       child: RecommendedProductCard(
                //         product: homeController.products[index],
                //         onFavoriteToggle: () {
                //           setState(() {
                //             homeController.products[index].isFavorite = !homeController.products[index].isFavorite;
                //           });
                //         },
                //       ),
                //     );
                //   },
                // ),
                Spacing.height(100),
              ],
            ),
          ),
        ),
        SizedBox(height: MediaQuery.of(context).size.height),
        Obx(
          () {
            return controller.planCheck.value == true
                ? SizedBox()
                : Positioned(
                    bottom: 15.h,
                    left: 16.w,
                    right: 16.w,
                    child: CommonButton(
                        width: double.infinity,
                        text: 'Subscribe Vitamin A Pack',
                        onPressed: () {
                          controller.planCheck.value = true;
                        }),
                  );
          },
        ),
      ],
    );
  }
}

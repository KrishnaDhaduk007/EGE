// import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
// import 'package:ege_main_app/farmer/screen/get_help/farmer_get_help_screen.dart';
// import 'package:ege_main_app/utils/app_texts.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/utils/images.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:percent_indicator/flutter_percent_indicator.dart';
//
// /// add new N.
// class CustomerMobileCarbonImpactScreen extends StatefulWidget {
//   const CustomerMobileCarbonImpactScreen({super.key});
//
//   @override
//   State<CustomerMobileCarbonImpactScreen> createState() => _CustomerMobileCarbonImpactScreenState();
// }
//
// class _CustomerMobileCarbonImpactScreenState extends State<CustomerMobileCarbonImpactScreen> {
//   final ProfileController profileController = Get.put(ProfileController());
//
//   @override
//   void initState() {
//     profileController.getCO2Summary();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.pinkMagenta,
//       appBar: CommonAppBar(
//         forceMaterialTransparency: true,
//         iconColor: AppColors.backGroundColor,
//         textColor: AppColors.backGroundColor,
//         title: AppTexts.carbonImpactTitle,
//         leading: InkWell(
//           onTap: () {
//             Get.back();
//           },
//           child: Icon(Icons.arrow_back, color: AppColors.backGroundColor),
//         ),
//         actions: [
//           IconButton(
//             icon: getSvgImage(ImagePath.questionCircleOutlined, color: AppColors.backGroundColor),
//             onPressed: () {
//               Get.to(GetHelpScreen());
//             },
//           ),
//         ],
//       ),
//       body: Stack(
//         children: [
//           Column(
//             children: [
//               Spacing.height(18),
//               Container(
//                 margin: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
//                 // height: 190.h,
//                 width: 327.w,
//                 padding: AppDimensions.marginAllMedium,
//                 decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(16.r)),
//                 child: Column(
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             CommonText(
//                               text: AppTexts.todayCO2Saved,
//                               color: AppColors.buttonColor,
//                               fontSize: AppDimensions.fontSmall - 2,
//                               fontWeight: FontWeight.w700,
//                             ),
//                             Spacing.height(2),
//                             CommonText(
//                               text: "1.25${AppTexts.kg}",
//                               color: AppColors.pinkMagenta,
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ],
//                         ),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           children: [
//                             CommonText(
//                               text: AppTexts.pointsEarned,
//                               color: AppColors.buttonColor,
//                               fontSize: AppDimensions.fontSmall - 2,
//                               fontWeight: FontWeight.w700,
//                             ),
//                             Spacing.height(2),
//                             CommonText(
//                               text: "834 ${AppTexts.points}",
//                               color: AppColors.darkOrange,
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                     Container(
//                       padding: EdgeInsets.only(
//                         left: 16.w,
//                         right: 16.w,
//                       ),
//                       decoration: BoxDecoration(
//                         color: AppColors.backGroundColor,
//                         borderRadius: BorderRadius.circular(16),
//                       ),
//                       height: 120.h,
//                       child: LineChart(
//                         LineChartData(
//                           titlesData: FlTitlesData(
//                             bottomTitles: AxisTitles(
//                               sideTitles: SideTitles(
//                                 showTitles: true,
//                                 interval: 1,
//                                 getTitlesWidget: (value, meta) {
//                                   final dates = ['24 May', '25 May', '26 May', '27 May', '28 May'];
//                                   if (value.toInt() >= 0 && value.toInt() < dates.length) {
//                                     return CommonText(
//                                       text: dates[value.toInt()],
//                                       color: AppColors.blueLightGray,
//                                       fontSize: AppDimensions.fontSmall - 2,
//                                       fontWeight: FontWeight.w600,
//                                     );
//                                   }
//                                   return SizedBox.shrink();
//                                 },
//                               ),
//                             ),
//                             leftTitles: AxisTitles(
//                               sideTitles: SideTitles(showTitles: false),
//                             ),
//                             rightTitles: AxisTitles(
//                               sideTitles: SideTitles(showTitles: false),
//                             ),
//                             topTitles: AxisTitles(
//                               sideTitles: SideTitles(showTitles: false),
//                             ),
//                           ),
//                           gridData: FlGridData(show: false),
//                           borderData: FlBorderData(show: false),
//                           lineBarsData: [
//                             LineChartBarData(
//                               spots: [
//                                 FlSpot(0, 1),
//                                 FlSpot(1, 2.2),
//                                 FlSpot(2, 1.8),
//                                 FlSpot(3, 2.5),
//                                 FlSpot(4, 2),
//                               ],
//                               isCurved: true,
//                               color: AppColors.darkOrange,
//                               barWidth: 1,
//                               dotData: FlDotData(show: false),
//                             ),
//                             LineChartBarData(
//                               spots: [
//                                 FlSpot(0, 1.5),
//                                 FlSpot(1, 1.7),
//                                 FlSpot(2, 2.8),
//                                 FlSpot(3, 2.2),
//                                 FlSpot(4, 2.9),
//                               ],
//                               isCurved: true,
//                               color: AppColors.pinkMagenta,
//                               barWidth: 1,
//                               dotData: FlDotData(show: false),
//                             ),
//                           ],
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//               Spacing.height(88),
//               Expanded(
//                 child: Container(
//                   color: AppColors.backGroundColor,
//                   child: SingleChildScrollView(
//                     child: Padding(
//                       padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Spacing.height(80),
//                           CommonText(
//                             text: AppTexts.benefit,
//                             color: AppColors.buttonColor,
//                             fontSize: AppDimensions.fontXMedium,
//                             fontWeight: FontWeight.w700,
//                           ),
//                           Spacing.height(16),
//                           ListView.builder(
//                             itemCount: profileController.items.length,
//                             shrinkWrap: true,
//                             itemBuilder: (context, index) {
//                               final item = profileController.items[index];
//                               return Column(
//                                 children: [
//                                   Container(
//                                     padding: EdgeInsets.all(15.r),
//                                     decoration: BoxDecoration(
//                                       color: AppColors.backGroundColor,
//                                       borderRadius: BorderRadius.circular(12.r),
//                                       border: Border.all(color: AppColors.lightXGray, width: 1.5.w),
//                                     ),
//                                     child: Row(
//                                       children: [
//                                         Container(
//                                           padding: EdgeInsets.all(12.r),
//                                           decoration: BoxDecoration(color: AppColors.lightXXGray, shape: BoxShape.circle),
//                                           child: getSvgImage(item['icon']),
//                                         ),
//                                         Spacing.width(10),
//                                         Expanded(
//                                           child: Column(
//                                             crossAxisAlignment: CrossAxisAlignment.start,
//                                             children: [
//                                               CommonText(
//                                                 text: "${item['title']}",
//                                                 color: AppColors.buttonColor,
//                                                 fontSize: AppDimensions.fontMedium,
//                                                 fontWeight: FontWeight.w700,
//                                               ),
//                                               if ((item['subtitle'] as String).isNotEmpty) ...[
//                                                 Spacing.height(4),
//                                                 CommonText(
//                                                   text: item['subtitle'],
//                                                   color: AppColors.buttonColor,
//                                                   fontSize: AppDimensions.fontSmall - 2,
//                                                   fontWeight: FontWeight.w500,
//                                                 ),
//                                               ],
//                                             ],
//                                           ),
//                                         ),
//                                         Icon(Icons.arrow_forward_ios, color: AppColors.blueLightGray, size: 16.r),
//                                       ],
//                                     ),
//                                   ),
//                                   if (index != profileController.items.length - 1) Spacing.height(16),
//                                 ],
//                               );
//                             },
//                           )
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           Positioned(
//             top: 230.h,
//             left: 24.w,
//             right: 24.w,
//             child: Container(
//               padding: EdgeInsets.all(16.r),
//               decoration: BoxDecoration(
//                 color: AppColors.backGroundColor,
//                 borderRadius: BorderRadius.only(topLeft: Radius.circular(16.r), topRight: Radius.circular(16.r)),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       CommonText(
//                         text: AppTexts.whatsOtherSaved,
//                         color: AppColors.buttonColor,
//                         fontSize: AppDimensions.fontMedium,
//                         fontWeight: FontWeight.w700,
//                       ),
//                       CommonText(
//                         text: "100mg ${AppTexts.cO2Average}",
//                         color: AppColors.buttonColor,
//                         fontSize: AppDimensions.fontSmall - 2,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ],
//                   ),
//                   Spacing.height(16),
//                   LinearPercentIndicator(
//                     lineHeight: 12.0.h,
//                     percent: 0.7,
//                     progressColor: AppColors.buttonColor,
//                     backgroundColor: AppColors.pinkMagenta,
//                     barRadius: Radius.circular(20.r),
//                     linearStrokeCap: LinearStrokeCap.roundAll,
//                     animation: true,
//                     animationDuration: 1000,
//                     center: CommonText(
//                       text: AppTexts.you,
//                       color: AppColors.backGroundColor,
//                       fontSize: AppDimensions.fontSmall - 4.sp,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   Spacing.height(16),
//                   CommonText(
//                     text: AppTexts.othersAreSavingMoreCO2AndEarnTheir,
//                     color: AppColors.blueLightGray,
//                     fontSize: AppDimensions.fontSmall - 2.sp,
//                     fontWeight: FontWeight.w500,
//                   ),
//                   Spacing.height(16),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/farmer/screen/get_help/farmer_get_help_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';

import '../../../../utils/storage.dart';

/// add new N.
class CustomerMobileCarbonImpactScreen extends StatefulWidget {
  const CustomerMobileCarbonImpactScreen({super.key});

  @override
  State<CustomerMobileCarbonImpactScreen> createState() => _CustomerMobileCarbonImpactScreenState();
}

class _CustomerMobileCarbonImpactScreenState extends State<CustomerMobileCarbonImpactScreen> {
  final ProfileController profileController = Get.put(ProfileController());

  @override
  void initState() {
    final storedToken = GetStorageData().getStorage(GetStorageData.authToken);
    if(storedToken != null){
      profileController.getCO2Summary();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pinkMagenta,
      appBar: CommonAppBar(
        forceMaterialTransparency: true,
        iconColor: AppColors.backGroundColor,
        textColor: AppColors.backGroundColor,
        title: AppTexts.carbonImpactTitle,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.backGroundColor),
        ),
        actions: [
          IconButton(
            icon: getSvgImage(ImagePath.questionCircleOutlined, color: AppColors.backGroundColor),
            onPressed: () {
              Get.to(GetHelpScreen());
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Spacing.height(18),
              Container(
                margin: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
                width: 327.w,
                padding: AppDimensions.marginAllMedium,
                decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(16.r)),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonText(
                              text: AppTexts.todayCO2Saved,
                              color: AppColors.buttonColor,
                              fontSize: AppDimensions.fontSmall - 2,
                              fontWeight: FontWeight.w700,
                            ),
                            Spacing.height(2),
                            CommonText(
                              text: "${profileController.co2SummaryData.value?.summary.totalCO2SavedGrams}${AppTexts.kg}",
                              color: AppColors.pinkMagenta,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: FontWeight.w700,
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            CommonText(
                              text: AppTexts.pointsEarned,
                              color: AppColors.buttonColor,
                              fontSize: AppDimensions.fontSmall - 2,
                              fontWeight: FontWeight.w700,
                            ),
                            Spacing.height(2),
                            CommonText(
                              text: "${profileController.co2SummaryData.value?.summary.totalRewardPoints ?? 00} ${AppTexts.points}",
                              color: AppColors.darkOrange,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: FontWeight.w700,
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 16.w, right: 16.w),
                      decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(16)),
                      height: 120.h,
                      child: Obx(() {
                        if (profileController.isCO2SummaryLoading.value) {
                          return Center(child: CommonLoader());
                        }

                        final monthlyData = profileController.co2SummaryData.value?.monthlyBreakdown ?? [];
                        if (monthlyData.isEmpty) {
                          return LineChart(
                            LineChartData(
                              titlesData: FlTitlesData(
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    interval: 1,
                                    getTitlesWidget: (value, meta) {
                                      final dates = ['24 May', '25 May', '26 May', '27 May', '28 May'];
                                      if (value.toInt() >= 0 && value.toInt() < dates.length) {
                                        return CommonText(
                                          text: dates[value.toInt()],
                                          color: AppColors.blueLightGray,
                                          fontSize: AppDimensions.fontSmall - 2,
                                          fontWeight: FontWeight.w600,
                                        );
                                      }
                                      return SizedBox.shrink();
                                    },
                                  ),
                                ),
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                                rightTitles: AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                                topTitles: AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                              ),
                              gridData: FlGridData(show: false),
                              borderData: FlBorderData(show: false),
                              lineBarsData: [
                                LineChartBarData(
                                  spots: [
                                    FlSpot(0, 1),
                                    FlSpot(1, 2.2),
                                    FlSpot(2, 1.8),
                                    FlSpot(3, 2.5),
                                    FlSpot(4, 2),
                                  ],
                                  isCurved: true,
                                  color: AppColors.darkOrange,
                                  barWidth: 1,
                                  dotData: FlDotData(show: false),
                                ),
                                LineChartBarData(
                                  spots: [
                                    FlSpot(0, 1.5),
                                    FlSpot(1, 1.7),
                                    FlSpot(2, 2.8),
                                    FlSpot(3, 2.2),
                                    FlSpot(4, 2.9),
                                  ],
                                  isCurved: true,
                                  color: AppColors.pinkMagenta,
                                  barWidth: 1,
                                  dotData: FlDotData(show: false),
                                ),
                              ],
                            ),
                          );
                        }

                        // Dynamic chart with real data
                        final spots1 = <FlSpot>[];
                        final spots2 = <FlSpot>[];
                        final dates = <String>[];

                        for (int i = 0; i < monthlyData.length; i++) {
                          final month = monthlyData[i];
                          dates.add(month.month);
                          spots1.add(FlSpot(i.toDouble(), (month.co2SavedGrams / 1000.0).toDouble()));
                          spots2.add(FlSpot(i.toDouble(), (month.rewardPoints / 100.0).toDouble()));
                        }

                        return LineChart(
                          LineChartData(
                            titlesData: FlTitlesData(
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  interval: 1,
                                  getTitlesWidget: (value, meta) {
                                    final index = value.toInt();
                                    if (index >= 0 && index < dates.length) {
                                      final monthName = dates[index].split(' ')[0];
                                      return CommonText(
                                        text: monthName,
                                        color: AppColors.blueLightGray,
                                        fontSize: AppDimensions.fontSmall - 2,
                                        fontWeight: FontWeight.w600,
                                      );
                                    }
                                    return SizedBox.shrink();
                                  },
                                ),
                              ),
                              leftTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                              rightTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                              topTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                            ),
                            gridData: FlGridData(show: false),
                            borderData: FlBorderData(show: false),
                            lineBarsData: [
                              LineChartBarData(
                                spots: spots1.isNotEmpty ? spots1 : [FlSpot(0, 0)],
                                isCurved: true,
                                color: AppColors.darkOrange,
                                barWidth: 1,
                                dotData: FlDotData(show: false),
                              ),
                              LineChartBarData(
                                spots: spots2.isNotEmpty ? spots2 : [FlSpot(0, 0)],
                                isCurved: true,
                                color: AppColors.pinkMagenta,
                                barWidth: 1,
                                dotData: FlDotData(show: false),
                              ),
                            ],
                          ),
                        );
                      }),
                    )
                  ],
                ),
              ),
              Spacing.height(88),
              Expanded(
                child: Container(
                  color: AppColors.backGroundColor,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Spacing.height(80),
                          CommonText(
                            text: AppTexts.benefit,
                            color: AppColors.buttonColor,
                          ),
                          Spacing.height(16),
                          ListView.builder(
                            itemCount: 1,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final item = {
                                'icon': "tag.svg",
                                'title': 'Special Voucher',
                                'subtitle': 'Get a special voucher from the store',
                              };

                              return Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(15.r),
                                    decoration: BoxDecoration(
                                      color: AppColors.backGroundColor,
                                      borderRadius: BorderRadius.circular(12.r),
                                      border: Border.all(color: AppColors.lightXGray, width: 1.5.w),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(12.r),
                                          decoration: BoxDecoration(color: AppColors.lightXXGray, shape: BoxShape.circle),
                                          child: getSvgImage(item['icon']!),
                                        ),
                                        Spacing.width(10),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              CommonText(
                                                text: "${item['title']}",
                                                color: AppColors.buttonColor,
                                                fontSize: AppDimensions.fontMedium,
                                                fontWeight: FontWeight.w700,
                                              ),
                                              if ((item['subtitle'] as String).isNotEmpty) ...[
                                                Spacing.height(4),
                                                CommonText(
                                                  text: "${item['subtitle']}",
                                                  color: AppColors.buttonColor,
                                                  fontSize: AppDimensions.fontSmall - 2,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                        Icon(Icons.arrow_forward_ios, color: AppColors.blueLightGray, size: 16.r),
                                      ],
                                    ),
                                  ),
                                  if (index != 0) Spacing.height(16),
                                ],
                              );
                            },
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 230.h,
            left: 24.w,
            right: 24.w,
            child: Container(
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: AppColors.backGroundColor,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(16.r), topRight: Radius.circular(16.r)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommonText(
                        text: AppTexts.whatsOtherSaved,
                        color: AppColors.buttonColor,
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: FontWeight.w700,
                      ),
                      CommonText(
                        text: "${profileController.co2SummaryData.value?.summary.grams ?? 00}mg ${AppTexts.cO2Average}",
                        color: AppColors.buttonColor,
                        fontSize: AppDimensions.fontSmall - 2,
                        fontWeight: FontWeight.w700,
                      ),
                    ],
                  ),
                  Spacing.height(16),
                  LinearPercentIndicator(
                    lineHeight: 12.0.h,
                    percent: profileController.co2SummaryData.value?.summary?.grams != null ? (profileController.co2SummaryData.value!.summary!.grams / 1000.0).clamp(0.0, 1.0) : 0.7,
                    progressColor: AppColors.buttonColor,
                    backgroundColor: AppColors.pinkMagenta,
                    barRadius: Radius.circular(20.r),
                    linearStrokeCap: LinearStrokeCap.roundAll,
                    animation: true,
                    animationDuration: 1000,
                    center: CommonText(
                      text: AppTexts.you,
                      color: AppColors.backGroundColor,
                      fontSize: AppDimensions.fontSmall - 4.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacing.height(16),
                  CommonText(
                    text: AppTexts.othersAreSavingMoreCO2AndEarnTheir,
                    color: AppColors.blueLightGray,
                    fontSize: AppDimensions.fontSmall - 2.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  Spacing.height(16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

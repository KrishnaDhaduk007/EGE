import 'package:ege_main_app/customer/web_updated/screens/screens/c_web_map.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

import '../../../../../utils/colors.dart';
import '../../../../../utils/constant.dart';
import '../../../../controller/profile/profile_controller.dart';
import '../../../../controller/search/search_controller.dart';
import '../../../../widgets/common_text.dart';
import '../../../../widgets/common_web_appbar.dart';
import '../../../../widgets/common_web_footer.dart';
import '../../../../widgets/constant_widget.dart';
import '../../../../widgets/spacing_widget.dart';
import '../../../c_web_widget/c_web_common_header_widget.dart';

class CWebCarbonImpactScreen extends StatefulWidget {
  const CWebCarbonImpactScreen({super.key});

  @override
  State<CWebCarbonImpactScreen> createState() => _CWebCarbonImpactScreenState();
}

class _CWebCarbonImpactScreenState extends State<CWebCarbonImpactScreen> {
  final ProductSearchController searchController =
  Get.put(ProductSearchController());
  final ProfileController controller = Get.put(ProfileController());

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            CommonHeaderWidget(isTopBanner: true,
              onPressed: (){
                Get.to(CWebMap());
              },),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Header row
                  Spacing.height(50),

                  CommonText(
                    text: 'Carbon Impact',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.originalBold,
                  ),
                  Spacing.height(100),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
                    height: 250.h,
                    width: Get.width/3,
                    padding: AppDimensions.marginAllMedium,
                    decoration: BoxDecoration(
                      color: AppColors.backGroundColor,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CommonText(
                                  text: "Today CO2 saved",
                                  color: AppColors.buttonColor,
                                  fontSize: AppDimensions.fontXMedium,
                                  fontWeight: AppFontWeights.originalBold,
                                ),
                                Spacing.height(2),
                                CommonText(
                                  text: "1.25kg",
                                  color: AppColors.darkGreen,
                                  fontSize: AppDimensions.fontMedium,
                                  fontWeight: FontWeight.w700,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                CommonText(
                                  text: "Points earned",
                                  color: AppColors.buttonColor,
                                  fontSize: AppDimensions.fontXMedium,
                                  fontWeight: AppFontWeights.originalBold,
                                ),
                                Spacing.height(2),
                                CommonText(
                                  text: "834 points",
                                  color: AppColors.darkOrange,
                                  fontSize: AppDimensions.fontMedium,
                                  fontWeight: FontWeight.w700,
                                ),
                              ],
                            ),
                          ],
                        ),
                        Container(
                          padding: EdgeInsets.only(
                            left: 16.w,
                            right: 16.w,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.backGroundColor,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          height: 120.h,
                          child: LineChart(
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
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      // color: AppColors.borderColor,
                      border: Border.all(color: AppColors.borderColor),
                      borderRadius: BorderRadius.circular(16.r,),
                        // topLeft: Radius.circular(16.r),
                        // topRight: Radius.circular(16.r),
                      // ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CommonText(
                              text: "What\'s other saved",
                              color: AppColors.buttonColor,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: FontWeight.w700,
                            ),
                            CommonText(
                              text: "100mg CO2 Average",
                              color: AppColors.buttonColor,
                              fontSize: AppDimensions.fontSmall - 2,
                              fontWeight: FontWeight.w700,
                            ),
                          ],
                        ),
                        Spacing.height(16),
                        SegmentedPercentBar(you: 0.70, others: 0.3,),
                        Spacing.height(16),
                        CommonText(
                          text: "Others are saving more CO2 and earn their you. Compare and discover easy ways to catch up!",
                          color: AppColors.blueLightGray,
                          fontSize: AppDimensions.fontSmall - 2,
                          fontWeight: FontWeight.w500,
                        ),
                        Spacing.height(16),
                      ],
                    ),
                  ),
                  Spacing.height(20),

                  CommonText(
                    text: 'Benefit',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.originalBold,
                  ),
                  Spacing.height(20),

                  SizedBox(
                    height: 100, // Adjust height as needed
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.items.length,
                      separatorBuilder: (context, index) => SizedBox(width: 12), // spacing between cards
                      itemBuilder: (context, index) {
                        final item = controller.items[index];
                        return Container(
                          width: Get.width/4,
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                          decoration: BoxDecoration(
                            color: AppColors.backGroundColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.lightXGray, width: 1),
                          ),
                          child: Row(
                            children: [
                              // Left icon
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppColors.lightXXGray,
                                  shape: BoxShape.circle,
                                ),
                                child: getSvgImage(item['icon']),
                              ),
                              SizedBox(width: 10),

                              // Title + subtitle
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      item['title'],
                                      style: TextStyle(
                                        fontSize: AppDimensions.fontMedium,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.buttonColor,
                                      ),
                                    ),
                                    if ((item['subtitle'] as String).isNotEmpty)
                                      Text(
                                        item['subtitle'],
                                        style: TextStyle(
                                          fontSize: AppDimensions.fontSmall,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.blueLightGray,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                  ],
                                ),
                              ),

                              // Right arrow
                              Icon(Icons.arrow_forward_ios,
                                  color: AppColors.blueLightGray, size: 16),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  // Pagination row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      DropdownButtonHideUnderline(
                        child: DropdownButton<int>(
                          value: 5,
                          items: [5, 10, 20]
                              .map((e) => DropdownMenuItem<int>(
                              value: e, child:  CommonText(
                            text: "Show result:        $e",
                            fontSize: AppDimensions.fontNenoSmall,
                            color: AppColors.slateGray,
                            fontWeight: AppFontWeights.originalBold,
                          )))
                              .toList(),dropdownColor: AppColors.backGroundColor,
                          onChanged: (_) {},icon: Icon(Icons.keyboard_arrow_down_rounded),
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                              icon:  Icon(Icons.chevron_left,color: AppColors.blackColor.withOpacity(0.2)),
                              onPressed: () {}),
                          for (var i = 1; i <= 5; i++)
                            Padding(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 4),
                              child: CircleAvatar(
                                backgroundColor: i == 2
                                    ? Colors.green.withOpacity(0.2)
                                    : Colors.grey.shade200,
                                child:  CommonText(
                                  text: "$i",
                                  fontSize: AppDimensions.fontNenoSmall,
                                  color: i==2 ? AppColors.greenColor :AppColors.blackColor.withOpacity(0.2),
                                  fontWeight: AppFontWeights.originalBold,
                                ),
                              ),
                            ),
                          IconButton(
                              icon:  Icon(Icons.chevron_right,color: AppColors.blackColor.withOpacity(0.2),),
                              onPressed: () {}),
                        ],
                      )
                    ],
                  ),
                  Spacing.height(100),
                  CommonWebFooter(padding: EdgeInsets.zero),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class SegmentedPercentBar extends StatelessWidget {
  final double you;    // 0..1
  final double others; // 0..1, you + others <= 1
  final double height;

  const SegmentedPercentBar({
    super.key,
    required this.you,
    required this.others,
    this.height = 20,
  });

  @override
  Widget build(BuildContext context) {
    final youFlex = (you * 1000).round();
    final othersFlex = (others * 1000).round();
    final restFlex = (1000 - youFlex - othersFlex).clamp(0, 1000);

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        children: [
          // light remainder background
          Container(height: height, decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black, Colors.green],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),), // your light bg
          // colored segments
          Row(
            children: [
              Expanded(flex: youFlex, child: Container(color: AppColors.buttonColor)),
              Expanded(flex: othersFlex, child: Container(color: AppColors.successGreen)),
              Expanded(flex: restFlex, child: const SizedBox.shrink()),
            ],
          ),
          // labels
          Positioned.fill(
            child: Row(
              children: [
                Expanded(
                  flex: youFlex,
                  child: Center(
                    child: CommonText(
                      text: "You",
                      color: AppColors.backGroundColor,
                      fontSize: AppDimensions.fontSmall - 4,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  flex: othersFlex,
                  child: Center(
                    child: CommonText(
                      text: "Others",
                      color: AppColors.backGroundColor,
                      fontSize: AppDimensions.fontSmall - 4,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(flex: restFlex, child: const SizedBox.shrink()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

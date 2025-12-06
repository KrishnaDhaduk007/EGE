import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/controller/earnings/delivery_earnings_contoller.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

enum ChartType { earnings, bonus, delivery }

class DeliveryEarningsScreen extends StatefulWidget {
   const DeliveryEarningsScreen({super.key});

  @override
  State<DeliveryEarningsScreen> createState() => _DeliveryEarningsScreenState();
}

class _DeliveryEarningsScreenState extends State<DeliveryEarningsScreen> {
  final DEarningsController dEarningsController = Get.put(DEarningsController());

  @override
  void initState() {
    dEarningsController.getEarningsData();
    super.initState();
  }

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
        title: "Earnings",
        actions: [
          getSvgImage("filter_image.svg", color: AppColors.buttonColor),
          Spacing.width(20)
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge,),
        child: Obx(() {
          return dEarningsController.isEarningsLoading.value ? Center(child: CircularProgressIndicator(color: AppColors.pinkMagenta)) : Column(
            children: [
              Spacing.height(18),
              EarningCardView(
                title: "This month earning",
                amount: "₹${(dEarningsController.earningsData.value?.totalEarnings?.toString().isNotEmpty ?? false)
                    ? dEarningsController.earningsData.value!.totalEarnings
                    : "00"}",
                percent: "${(dEarningsController.earningsData.value?.earningsChange?.toString().isNotEmpty ?? false)
                    ? dEarningsController.earningsData.value!.earningsChange
                    : "00"}",
                color: AppColors.pinkMagenta,
                isExpanded: true,
                chartType: ChartType.earnings,
                controller: dEarningsController,
              ),
              Spacing.height(16),
              Row(
                children:  [
                  Expanded(
                    child: EarningCardView(
                      title: "Bonus",
                      amount: "₹${(dEarningsController.earningsData.value?.bonus?.toString().isNotEmpty ?? false)
                          ? dEarningsController.earningsData.value!.bonus
                          : "00"}",

                      percent: "${(dEarningsController.earningsData.value?.bonusChange?.toString().isNotEmpty ?? false)
                          ? dEarningsController.earningsData.value!.bonusChange
                          : "00"}",
                      color: Colors.pink,
                      chartType: ChartType.bonus,
                      controller: dEarningsController,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: EarningCardView(
                      title: "Delivery",
                      amount: "${(dEarningsController.earningsData.value?.deliveryCount?.toString().isNotEmpty ?? false)
                          ? dEarningsController.earningsData.value!.deliveryCount
                          : "00"}",
                      percent: "${(dEarningsController.earningsData.value?.deliveriesChange?.toString().isNotEmpty ?? false)
                          ? dEarningsController.earningsData.value!.deliveriesChange
                          : "00"}",
                      color: AppColors.pinkMagenta,
                      chartType: ChartType.delivery,
                      controller: dEarningsController,
                    ),
                  ),
                ],
              ),
            ],
          );
        },)
      ),
    );
  }
}

class EarningCardView extends StatelessWidget {
  final String title;
  final String amount;
  final String percent;
  final Color color;
  final bool isExpanded;
  final ChartType? chartType;
  final DEarningsController? controller;

  const EarningCardView({
    super.key,
    required this.title,
    required this.amount,
    required this.percent,
    required this.color,
    this.isExpanded=false,
    this.chartType,
    this.controller,
  });

  // Helper method to get chart spots based on chart type
  List<FlSpot> _getChartSpots() {
    if (controller == null || chartType == null) {
      return const [
        FlSpot(0, 1),
        FlSpot(1, 1.8),
        FlSpot(2, 1.1),
        FlSpot(3, 1.7),
        FlSpot(4, 1.3),
        FlSpot(5, 2.0),
        FlSpot(6, 1.8),
      ];
    }

    switch (chartType!) {
      case ChartType.earnings:
        return controller!.getEarningsChartSpots();
      case ChartType.bonus:
        return controller!.getBonusChartSpots();
      case ChartType.delivery:
        return controller!.getDeliveryChartSpots();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.lightGray),
        borderRadius: BorderRadius.circular(16.r),
        color: AppColors.backGroundColor,
      ),
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              isExpanded ? SizedBox.shrink() :
              Padding(
                padding: EdgeInsets.only(right: 4.0.w),
                child: getSvgImage("dollar_circle_image.svg", height: 17.h, width: 17.w, color: AppColors.pinkMagenta),
              ),
              CommonText(
                text: title,
                fontSize: isExpanded ? AppDimensions.fontMedium : AppDimensions.fontSmall,
                color: isExpanded ? AppColors.slateGray : AppColors.buttonColor,
                fontWeight: isExpanded ? AppFontWeights.medium : AppFontWeights.bold,
              ),
            ],
          ),
          Spacing.height(12),
          isExpanded ?
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: amount,
                    fontSize: AppDimensions.fontXLarge32,
                    color: AppColors.buttonColor,
                    fontWeight: AppFontWeights.bold,
                  ),
                  Row(
                    children: [
                      Icon(Icons.trending_up, size: 16.sp, color: color),
                      Spacing.width(4),
                      CommonText(
                        text: percent,
                        fontSize: AppDimensions.fontSmall,
                        color: color,
                        fontWeight: AppFontWeights.semiBold,
                      ),
                    ],
                  )
                ],
              ),
              Spacing.width(25),
              Expanded(
                child: AspectRatio(
                  aspectRatio: 4,
                  child: LineChart(
                    LineChartData(
                      gridData: FlGridData(show: false),
                      titlesData: FlTitlesData(show: false),
                      borderData: FlBorderData(show: false),
                      lineBarsData: [
                        LineChartBarData(
                          spots: _getChartSpots(),
                          isCurved: true,
                          color: color,
                          dotData: FlDotData(show: false),
                          belowBarData: BarAreaData(show: false),
                          barWidth: 2,
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ) :
          Row(
            children: [
              CommonText(
                text: amount,
                fontSize: AppDimensions.fontXMedium,
                color: AppColors.buttonColor,
                fontWeight: AppFontWeights.extraBold,
              ),
              Row(
                children: [
                  Icon(Icons.trending_up, size: 16.sp, color: color),
                  Spacing.width(4),
                  CommonText(
                    text: percent,
                    fontSize: AppDimensions.fontSmall -4,
                    color: color,
                    fontWeight: AppFontWeights.semiBold,
                  ),
                ],
              ),
              Spacing.width(2),
              Expanded(
                child: AspectRatio(
                  aspectRatio: 5,
                  child: LineChart(
                    LineChartData(
                      gridData: FlGridData(show: false),
                      titlesData: FlTitlesData(show: false),
                      borderData: FlBorderData(show: false),
                      lineBarsData: [
                        LineChartBarData(
                          spots: _getChartSpots(),
                          isCurved: true,
                          color: color,
                          dotData: FlDotData(show: false),
                          belowBarData: BarAreaData(show: false),
                          barWidth: 2,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            ],
          ) ,
        ],
      ),
    );
  }
}

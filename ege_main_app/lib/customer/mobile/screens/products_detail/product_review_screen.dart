import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProductReviewScreen extends StatefulWidget {
  final String reviewType;

  const ProductReviewScreen({Key? key, required this.reviewType}) : super(key: key);

  @override
  _ProductReviewScreenState createState() => _ProductReviewScreenState();
}

class _ProductReviewScreenState extends State<ProductReviewScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: const Icon(Icons.close, color: AppColors.buttonColor),
        ),
        title: "Reviews",
        actions: [],
      ),
      body: Column(
        children: [
          // Tabs
          // Container(
          //   margin: EdgeInsets.symmetric(horizontal: 20),
          //   child: TabBar(
          //     controller: _tabController,
          //     labelColor: Colors.black,
          //     unselectedLabelColor: Colors.grey[500],
          //     indicatorColor: widget.reviewType.contains('CO2') ? Colors.green : Colors.orange,
          //     tabs: [
          //       Tab(text: 'Product Review'),
          //       Tab(text: 'CO₂ Review'),
          //     ],
          //   ),
          // ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            padding: EdgeInsets.all(5.r),
            decoration: BoxDecoration(
              color: Color(0xffF8FAFC),
              borderRadius: BorderRadius.circular(25),
            ),
            child: TabBar(
              controller: _tabController,
              labelColor: AppColors.buttonColor,
              unselectedLabelColor: Colors.grey[600],
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: widget.reviewType.contains('CO2') ? AppColors.pinkMagenta: AppColors.backGroundColor,
                // color: widget.reviewType.contains('CO2') ? Colors.green : AppColors.backGroundColor,
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              labelStyle: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              unselectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
              tabs: [
                Tab(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Text('Product Review'),
                  ),
                ),
                Tab(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Text('CO₂ Review'),
                  ),
                ),
              ],
            ),
          ),
          Spacing.height(20),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildProductReviewTab(),
                _buildCO2ReviewTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductReviewTab() {
    return SingleChildScrollView(
      padding: AppDimensions.paddingHorizontalXMedium,
      child: Column(
        children: [
          // Rating Overview
          Container(
            padding: EdgeInsets.all(20.r),
            decoration: BoxDecoration(
              // color: Colors.grey[50],
              border: Border.all(color: AppColors.borderColor),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      // crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        CommonText(
                          text: '4.9',
                          fontSize: 32,
                          fontWeight: AppFontWeights.bold,
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: 12.0.h),
                          child: CommonText(
                            text: '/5',
                            fontSize: AppDimensions.fontXMedium,
                          ),
                        ),
                      ],
                    ),
                    Spacing.height(4),
                    CommonText(
                      text: '25 Items • 60 Reviews',
                      color: AppColors.blueLightGray,
                      fontSize: 12,
                    ),
                    Spacing.height(8),
                    Row(
                      children: List.generate(5, (index) {
                        return Icon(
                          index < 5 ? Icons.star : Icons.star_border,
                          color: Colors.orange,
                          size: 20,
                        );
                      }),
                    ),
                  ],
                ),
                Spacing.width(40),
                Expanded(
                  child: Column(
                    children: [
                      _buildRatingBar('5 star', 70, AppColors.darkOrange),
                      _buildRatingBar('4 star', 50, AppColors.darkOrange),
                      _buildRatingBar('3 star', 30, AppColors.darkOrange),
                      _buildRatingBar('2 star', 25, AppColors.darkOrange),
                      _buildRatingBar('1 star', 20, AppColors.darkOrange),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Spacing.height(20),

          // User Reviews Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: 'User Reviews',
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.semiBold,
              ),
              getSvgImage("arrows_sort.svg"),
            ],
          ),

          SizedBox(height: 20),

          // Reviews List
          _buildReviewItem(
            'Emily Carter',
            '2 days ago',
            'Very fresh and crisp! Perfect for salads and cooking.',
            4.5,
            Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildCO2ReviewTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // CO2 Rating Overview
          Container(
            padding: EdgeInsets.all(20.r),
            decoration: BoxDecoration(
              // color: Colors.grey[50],
              border: Border.all(color: AppColors.borderColor),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      // crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        CommonText(
                          text: '4.9',
                          fontSize: 32,
                          fontWeight: AppFontWeights.bold,
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: 12.0.h),
                          child: CommonText(
                            text: '/5',
                            fontSize: AppDimensions.fontXMedium,
                          ),
                        ),
                      ],
                    ),
                    Spacing.height(4),
                    CommonText(
                      text: '25 Items • 60 Reviews',
                      color: AppColors.blueLightGray,
                      fontSize: 12,
                    ),
                    Spacing.height(8),
                    Row(
                      children: List.generate(5, (index) {
                        return Icon(
                          index < 5 ? Icons.star : Icons.star_border,
                          color: AppColors.pinkMagenta,
                          size: 20,
                        );
                      }),
                    ),
                  ],
                ),
                SizedBox(width: 40),
                Expanded(
                  child: Column(
                    children: [
                      _buildRatingBar('5 star', 70, AppColors.pinkMagenta),
                      _buildRatingBar('4 star', 50, AppColors.pinkMagenta),
                      _buildRatingBar('3 star', 30, AppColors.pinkMagenta),
                      _buildRatingBar('2 star', 25, AppColors.pinkMagenta),
                      _buildRatingBar('1 star', 20, AppColors.pinkMagenta),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Spacing.height(20),

          // User Reviews Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: 'User Reviews',
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.semiBold,
              ),
              getSvgImage("arrows_sort.svg"),
            ],
          ),
          Spacing.height(20),

          // CO2 Reviews List
          _buildReviewItem(
            'Emily Carter',
            '2 days ago',
            'Love that the product shows its CO2 rating. Makes eco-friendly choices easier!',
            4.5,
              AppColors.pinkMagenta,
            // Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildRatingBar(String label, double percentage, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(
            width: 40.w,
            child: CommonText(
              text: label,
              fontSize: AppDimensions.fontSmall,
              color: AppColors.blueLightGray,
            ),
          ),
          Spacing.width(8),
          Expanded(
            child: LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: AppColors.blueLightGray,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              borderRadius: BorderRadius.circular(2),
              minHeight: 7.h,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewItem(String name, String time, String review, double rating, Color color) {
    return Column(
      children: List.generate(
        5,
        (index) {
          return Container(
            margin: EdgeInsets.only(bottom: 16.h),
            // padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonText(
                      text: name,
                      fontWeight: AppFontWeights.semiBold,
                      fontSize: AppDimensions.fontMedium,
                    ),
                    Row(
                      children: List.generate(5, (index) {
                        return Icon(
                          index < rating ? Icons.star : Icons.star_border,
                          color: color,
                          size: 20,
                        );
                      }),
                    ),
                  ],
                ),
                Spacing.height(4),
                CommonText(
                  text: time,
                  color: AppColors.blueLightGray,
                  fontSize: AppDimensions.fontSmall,
                ),
                Spacing.height(10),
                CommonText(
                  text: review,
                  color: AppColors.lightXGray1,
                  fontSize: AppDimensions.fontMedium,
                ),
                Spacing.height(10),
                if (index < 4)
                  Divider(
                    color: AppColors.borderColor,
                    thickness: 1,
                    height: 20,
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

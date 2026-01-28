import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../controller/review/customer_review_contoller.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class ProductReviewScreen extends StatefulWidget {
  final String reviewType;
  final String productId;
  final double averageRating;

  const ProductReviewScreen({super.key, required this.reviewType, required this.productId, required this.averageRating});

  @override
  ProductReviewScreenState createState() => ProductReviewScreenState();
}

class ProductReviewScreenState extends State<ProductReviewScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late final CustomerReviewController customerReviewController;

  @override
  void initState() {
    super.initState();
    if (!Get.isRegistered<CustomerReviewController>()) {
      Get.put(CustomerReviewController());
    }
    customerReviewController = Get.find<CustomerReviewController>();
    customerReviewController.getCO2ReviewsByProduct(productId: widget.productId);
    _tabController = TabController(length: 2, vsync: this);
  }
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.close, color: AppColors.buttonColor),
        ),
        title: AppTexts.reviews,
        actions: [],
      ),
      body: Column(
        children: [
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
                    child: Text(AppTexts.productReview),
                  ),
                ),
                Tab(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Text(AppTexts.cO2Review),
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
                          text:"${widget.averageRating}",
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
                    Obx(() => CommonText(
                      text: '0 Items • ${customerReviewController.co2ReviewsList.length} Reviews',
                      color: AppColors.blueLightGray,
                      fontSize: 12,
                    ),),
                    Spacing.height(8),
                    Row(
                      children: List.generate(widget.averageRating.toInt(), (index) {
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
                      Obx(() {
                        final percentages = _calculateRatingPercentages();
                        return Column(
                          children: [
                            _buildRatingBar('5 star', percentages[5] ?? 0.0, AppColors.darkOrange),
                            _buildRatingBar('4 star', percentages[4] ?? 0.0, AppColors.darkOrange),
                            _buildRatingBar('3 star', percentages[3] ?? 0.0, AppColors.darkOrange),
                            _buildRatingBar('2 star', percentages[2] ?? 0.0, AppColors.darkOrange),
                            _buildRatingBar('1 star', percentages[1] ?? 0.0, AppColors.darkOrange),
                          ],
                        );
                      }),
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
                text: AppTexts.userReviews,
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.semiBold,
              ),
              getSvgImage("arrows_sort.svg"),
            ],
          ),

          SizedBox(height: 20),

          Obx(() {
            if (customerReviewController.isGetCO2ReviewsLoading.value) {
              return Center(child: CircularProgressIndicator());
            }
            if (customerReviewController.co2ReviewsList.isEmpty) {
              return Text("No review");
            }

            return Column(
              children: customerReviewController.co2ReviewsList.toSet().toList().map((review) {
                return _buildReviewItem(
                  review.userId ?? AppTexts.emilyCarter,
                  _formatTimeAgo(review.createdAt.toString()),
                  review.review ?? '',
                  review.rating ?? 0.0,
                  Colors.orange,ratingLength:  review.rating.toInt()
                );
              }).toList(),
            );
            
          }),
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
                          text: '${widget.averageRating}',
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
                      text: '0 Items • ${customerReviewController.co2ReviewsList.length} Reviews',
                      color: AppColors.blueLightGray,
                      fontSize: 12,
                    ),
                    Spacing.height(8),
                    RatingBar.builder(itemSize: 18,
                      initialRating: widget.averageRating,
                      minRating: 0.5,
                      direction: Axis.horizontal,
                      allowHalfRating: true,
                      itemCount: 5,unratedColor: AppColors.backGroundColor,
                      itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                      itemBuilder: (context, _) => Icon(
                        Icons.star,size: 10,
                        color: AppColors.pinkMagenta,
                      ), onRatingUpdate: (double value) {  },
                    ),
                  ],
                ),
                SizedBox(width: 40),
                Expanded(
                  child: Column(
                    children: [
                      Obx(() {
                        final percentages = _calculateRatingPercentages();
                        return Column(
                          children: [
                            _buildRatingBar('5 star', percentages[5] ?? 0.0, AppColors.pinkMagenta),
                            _buildRatingBar('4 star', percentages[4] ?? 0.0, AppColors.pinkMagenta),
                            _buildRatingBar('3 star', percentages[3] ?? 0.0, AppColors.pinkMagenta),
                            _buildRatingBar('2 star', percentages[2] ?? 0.0, AppColors.pinkMagenta),
                            _buildRatingBar('1 star', percentages[1] ?? 0.0, AppColors.pinkMagenta),
                          ],
                        );
                      }),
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
                text: AppTexts.userReviews,
                fontSize: AppDimensions.fontXMedium,
                fontWeight: AppFontWeights.semiBold,
              ),
              getSvgImage("arrows_sort.svg"),
            ],
          ),
          Spacing.height(20),

          Obx(() {
            if (customerReviewController.isGetCO2ReviewsLoading.value) {
              return Center(child: CommonLoader());
            }

            if (customerReviewController.co2ReviewsList.isEmpty) {
              return  CommonText(
                text: "No review",
                color: AppColors.blueLightGray,
                fontSize: AppDimensions.fontSmall,
              );
            }

            return Column(
              children: customerReviewController.co2ReviewsList.map((review) {
                return _buildReviewItem(
                   AppTexts.emilyCarter,
                  _formatTimeAgo(review.createdAt.toString()),
                  review.review ?? '',
                  review.rating ?? 0.0,
                  AppColors.pinkMagenta,ratingLength:  review.rating.toInt()
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }

  String _formatTimeAgo(String? dateString) {
    if (dateString == null || dateString.isEmpty) {
      return "Just now";
    }
    try {
      final dateTime = DateTime.parse(dateString);
      final now = DateTime.now();
      final difference = now.difference(dateTime);
      
      if (difference.inDays > 0) {
        return '${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'} ago';
      } else if (difference.inHours > 0) {
        return '${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago';
      } else {
        return 'Just now';
      }
    } catch (e) {
      return "Just now";
    }
  }

  // Calculate rating percentages dynamically
  Map<int, double> _calculateRatingPercentages() {
    if (customerReviewController.co2ReviewsList.isEmpty) {
      return {5: 0.0, 4: 0.0, 3: 0.0, 2: 0.0, 1: 0.0};
    }

    final totalReviews = customerReviewController.co2ReviewsList.length;
    final ratingCounts = {5: 0, 4: 0, 3: 0, 2: 0, 1: 0};

    for (final review in customerReviewController.co2ReviewsList) {
      final rating = review.rating?.round() ?? 0;
      if (rating >= 1 && rating <= 5) {
        ratingCounts[rating] = (ratingCounts[rating] ?? 0) + 1;
      }
    }

    return ratingCounts.map((rating, count) =>
      MapEntry(rating, totalReviews > 0 ? (count / totalReviews) * 100 : 0.0)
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

  Widget _buildReviewItem(String name, String time, String review, double rating, Color color,
      {
    int? ratingLength,
  }) {
    return  Container(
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
              RatingBar.builder(itemSize: 20,
                initialRating: rating,
                minRating: 0.5,
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,unratedColor: AppColors.whiteShadowColor,
                itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                itemBuilder: (context, _) => Icon(
                  Icons.star,size: 10,
                  color:color,
                ),
                onRatingUpdate: (value) {
                },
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
            Divider(
              color: AppColors.borderColor,
              thickness: 1,
              height: 20,
            ),
        ],
      ),
    );
  }
}

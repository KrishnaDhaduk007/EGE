import 'package:ege_main_app/customer/models/review/co2_review_model.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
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
    _tabController = TabController(length: 2, vsync: this);
    
    initData();
    
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) return;

      if (_tabController.index == 0) {
        if (customerReviewController.productReviewsList.isEmpty) {
          customerReviewController.getCO2ReviewsByProduct(productId: widget.productId, type: ApiParams.review);
        }
      } else {
        if (customerReviewController.co2ReviewsList.isEmpty) {
          customerReviewController.getCO2ReviewsByProduct(productId: widget.productId, type: ApiParams.co2Review);
        }
      }
    });
  }

  initData() {
    customerReviewController.getCO2ReviewsByProduct(productId: widget.productId, type: ApiParams.review);
    customerReviewController.getCO2ReviewsByProduct(productId: widget.productId, type: ApiParams.co2Review);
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
            margin: EdgeInsets.symmetric(horizontal: AppDimensions.paddingXMedium, vertical: AppDimensions.paddingSmall),
            padding: EdgeInsets.all(5.r),
            decoration: BoxDecoration(color: AppColors.lightXXGray, borderRadius: BorderRadius.circular(25.r)),
            child: TabBar(
              controller: _tabController,
              labelColor: AppColors.buttonColor,
              unselectedLabelColor: Colors.grey[600],
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(25.r),
                color: widget.reviewType.contains('CO2') ? AppColors.pinkMagenta : AppColors.backGroundColor,
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              labelStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: AppDimensions.fontMedium),
              unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: AppDimensions.fontMedium),
              tabs: [
                Tab(
                  child: Container(
                      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium, vertical: 8.h),
                      child: CommonText(
                        text: AppTexts.productReview,
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.buttonColor,
                      )),
                ),
                Tab(
                  child: Container(
                      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium, vertical: 8.h),
                      child: CommonText(
                        text: AppTexts.cO2Review,
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.buttonColor,
                      )),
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
    return RefreshIndicator(
      onRefresh: () async {
        initData();
      },
      color: AppColors.buttonColor,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: AppDimensions.paddingHorizontalXMedium,
        child: Column(
          children: [
          Container(
            padding: EdgeInsets.all(20.r),
            decoration: BoxDecoration(border: Border.all(color: AppColors.borderColor), borderRadius: BorderRadius.circular(12.r)),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CommonText(text: "${widget.averageRating}", fontSize: 32, fontWeight: AppFontWeights.bold, color: AppColors.buttonColor),
                        Padding(
                          padding: EdgeInsets.only(top: 12.0.h),
                          child: CommonText(text: '/5', fontSize: AppDimensions.fontXMedium, color: AppColors.buttonColor),
                        ),
                      ],
                    ),
                    Spacing.height(4),
                    Obx(
                      () => CommonText(
                        text: '0 ${AppTexts.items} • ${customerReviewController.productReviewsList.length} ${AppTexts.reviews}',
                        color: AppColors.blueLightGray,
                        fontSize: AppDimensions.fontSmall,
                      ),
                    ),
                    Spacing.height(8),
                    Row(
                      children: List.generate(widget.averageRating.toInt(), (index) {
                        return Icon(index < 5 ? Icons.star : Icons.star_border, color: AppColors.darkOrange, size: 20.sp);
                      }),
                    ),
                  ],
                ),
                Spacing.width(40),
                Expanded(
                  child: Column(
                    children: [
                      Obx(() {
                        final percentages = _calculateRatingPercentages(customerReviewController.productReviewsList);
                        return Column(
                          children: [
                            _ratingSection('5 ${AppTexts.star}', percentages[5] ?? 0.0, AppColors.darkOrange),
                            _ratingSection('4 ${AppTexts.star}', percentages[4] ?? 0.0, AppColors.darkOrange),
                            _ratingSection('3 ${AppTexts.star}', percentages[3] ?? 0.0, AppColors.darkOrange),
                            _ratingSection('2 ${AppTexts.star}', percentages[2] ?? 0.0, AppColors.darkOrange),
                            _ratingSection('1 ${AppTexts.star}', percentages[1] ?? 0.0, AppColors.darkOrange),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(text: AppTexts.userReviews, fontSize: AppDimensions.fontXMedium, fontWeight: AppFontWeights.semiBold),
              InkWell(
                onTap: () {
                  customerReviewController.productReviewsSort();
                },
                child: getSvgImage(ImagePath.arrowsSortSvg),
              ),
            ],
          ),
          Spacing.height(20),
          Obx(() {
            if (customerReviewController.isGetProductReviewsLoading.value) {
              return Center(child: CommonLoader());
            }

            if (customerReviewController.productReviewsList.isEmpty) {
              return NoDataFound(message: AppTexts.noReview);
            }

            return Column(
              children: customerReviewController.productReviewsList.toSet().toList().map((review) {
                return _reviewItem(
                  name: review.userName,
                  time: _formatTimeAgo(review.createdAt.toString()),
                  review: review.review,
                  rating: review.rating,
                  color: Colors.orange,
                  ratingLength: review.rating.toInt(),
                );
              }).toList(),
            );
          }),
        ],
      ),
    ));
  }

  Widget _buildCO2ReviewTab() {
    return RefreshIndicator(
      onRefresh: () async {
        initData();
      },
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.borderColor),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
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
                        text: '0 ${AppTexts.items} • ${customerReviewController.co2ReviewsList.length} ${AppTexts.reviews}',
                        color: AppColors.blueLightGray,
                        fontSize: AppDimensions.fontSmall,
                      ),
                      Spacing.height(8),
                      RatingBar.builder(
                        itemSize: 18,
                        initialRating: widget.averageRating,
                        minRating: 0.5,
                        direction: Axis.horizontal,
                        allowHalfRating: true,
                        itemCount: 5,
                        unratedColor: AppColors.backGroundColor,
                        itemPadding: EdgeInsets.symmetric(horizontal: 4.0.w),
                        itemBuilder: (context, _) => Icon(Icons.star, size: 10.sp, color: AppColors.pinkMagenta),
                        onRatingUpdate: (double value) {},
                      ),
                    ],
                  ),
                  Spacing.width(40),
                  Expanded(
                    child: Column(
                      children: [
                        Obx(() {
                          final percentages = _calculateRatingPercentages(customerReviewController.co2ReviewsList);
                          return Column(
                            children: [
                              _ratingSection('5 ${AppTexts.star}', percentages[5] ?? 0.0, AppColors.pinkMagenta),
                              _ratingSection('4 ${AppTexts.star}', percentages[4] ?? 0.0, AppColors.pinkMagenta),
                              _ratingSection('3 ${AppTexts.star}', percentages[3] ?? 0.0, AppColors.pinkMagenta),
                              _ratingSection('2 ${AppTexts.star}', percentages[2] ?? 0.0, AppColors.pinkMagenta),
                              _ratingSection('1 ${AppTexts.star}', percentages[1] ?? 0.0, AppColors.pinkMagenta),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText(
                  text: AppTexts.userReviews,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.semiBold,
                ),
                InkWell(
                  onTap: () {
                    customerReviewController.cO2ReviewsSort();
                  },
                  child: getSvgImage(ImagePath.arrowsSortSvg),
                ),
              ],
            ),
            Spacing.height(20),
            Obx(() {
              if (customerReviewController.isGetCO2ReviewsLoading.value) {
                return Center(child: CommonLoader());
              }

              if (customerReviewController.co2ReviewsList.isEmpty) {
                return CommonText(
                  text: "No review",
                  color: AppColors.blueLightGray,
                  fontSize: AppDimensions.fontSmall,
                );
              }

              return Column(
                children: customerReviewController.co2ReviewsList.map((review) {
                  return _reviewItem(
                  name: review.userName,
                  time: _formatTimeAgo(review.createdAt.toString()),
                  review: review.review ?? '',
                  rating: review.rating ?? 0.0,
                  color: AppColors.pinkMagenta,
                  ratingLength: review.rating.toInt()
                );
                }).toList(),
              );
            }),
          ],
        ),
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

  Map<int, double> _calculateRatingPercentages(List<CO2ReviewModel> reviewList) {
    if (reviewList.isEmpty) {
      return {5: 0.0, 4: 0.0, 3: 0.0, 2: 0.0, 1: 0.0};
    }

    final totalReviews = reviewList.length;
    final ratingCounts = {5: 0, 4: 0, 3: 0, 2: 0, 1: 0};

    for (final review in reviewList) {
      final rating = review.rating.round() ?? 0;
      if (rating >= 1 && rating <= 5) {
        ratingCounts[rating] = (ratingCounts[rating] ?? 0) + 1;
      }
    }

    return ratingCounts.map((rating, count) => MapEntry(rating, totalReviews > 0 ? (count / totalReviews) * 100 : 0.0));
  }

  Widget _ratingSection(String label, double percentage, Color color) {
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

  Widget _reviewItem({required String name, required String time, required String review, required double rating, required Color color, int? ratingLength}) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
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
              RatingBar.builder(
                itemSize: 20,
                initialRating: rating,
                minRating: 0.5,
                direction: Axis.horizontal,
                allowHalfRating: true,tapOnlyMode: true,
                ignoreGestures: true,
                itemCount: 5,
                unratedColor: AppColors.whiteShadowColor,
                itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                itemBuilder: (context, _) => Icon(
                  Icons.star,
                  size: 10,
                  color: color,
                ),
                onRatingUpdate: (value) {},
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

import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_rating_bar.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerWebWishlistDetailsScreen extends StatefulWidget {
  const CustomerWebWishlistDetailsScreen({super.key});

  @override
  CustomerWebWishlistDetailsScreenState createState() => CustomerWebWishlistDetailsScreenState();
}

class CustomerWebWishlistDetailsScreenState extends State<CustomerWebWishlistDetailsScreen> {
  final ProductSearchController searchController = Get.put(ProductSearchController());
  final ProfileController profileController = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isDesktop = constraints.maxWidth > 900;
          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 1300.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonWebAppbar(
                      controller: searchController.searchValueController,
                      focusNode: searchController.searchFocusNode,
                      onChanged: searchController.onTextChanged,
                      searchItems: searchController.performSearch(searchController.searchText.value),
                      onSearchItemSelected: (item) {
                        searchController.onSearchSubmitted(item.title);
                      },
                      bagTap: () {},
                      notificationTap: () {},
                    ),
                    isDesktop ? _buildDesktopLayout() : _buildMobileLayout(),
                    Spacing.height(80),
                    CommonWebFooter(
                      padding: EdgeInsets.zero,
                    ),
                    Spacing.height(30),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 40.w,
      ),
      child: Column(
        children: [
          Spacing.height(34),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: _buildProductImagesReviewSection(),
              ),
              Spacing.width(50),
              Expanded(
                flex: 1,
                child: _buildProductInfo(),
              ),
            ],
          ),
          Spacing.height(60),
          _buildCustomerReviews(),
        ],
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Spacing.height(24),
        _buildProductImagesReviewSection(),
        Spacing.height(16),
        _buildProductInfo(),
        Spacing.height(24),
        _buildCustomerReviews(),
      ],
    );
  }

  Widget _buildProductImagesReviewSection() {
    return Column(
      children: [
        Container(
          height: 600.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18.r),
            child: Image.network(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnZBhMH7F0jDDfVW7pa9aa0O7i8dKhd3ZHyQ&s',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Icon(
                    Icons.image,
                    size: 100,
                  ),
                );
              },
            ),
          ),
        ),
        Spacing.height(12),
        Row(
          children: List.generate(3, (index) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      profileController.selectedImageIndex = index;
                    });
                  },
                  child: Container(
                    height: 143.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18.r),
                      border: Border.all(
                        color: profileController.selectedImageIndex == index
                            ? AppColors.pinkMagenta
                            : Colors.transparent,
                        width: 1.w,
                      ),
                      image: const DecorationImage(
                        image: NetworkImage(
                            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnZBhMH7F0jDDfVW7pa9aa0O7i8dKhd3ZHyQ&s"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildProductInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CommonText(
              text: "White onions",
              fontSize: AppDimensions.fontXLarge32,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
            Spacing.width(12),
            Container(
              height: 44.h,
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingSmall,
              ),
              decoration: BoxDecoration(
                color: AppColors.pinkMagenta,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  getSvgImage("carbon.svg"),
                  Spacing.width(4),
                  CommonText(
                    text: "Low Carbon",
                    fontSize: AppDimensions.fontSmall - 2,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.backGroundColor,
                  ),
                ],
              ),
            ),
            Spacer(),
            Obx(() => GestureDetector(
                  onTap: () {
                    profileController.toggleFavorite();
                  },
                  child: Container(
                    padding: AppDimensions.paddingAllSmall,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.lightGray),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      profileController.isFavorite.value
                          ? Icons.favorite
                          : Icons.favorite_outline,
                      color: profileController.isFavorite.value
                          ? AppColors.buttonColor
                          : Colors.grey[600],
                    ),
                  ),
                )),
          ],
        ),
        Spacing.height(15),
        Row(
          children: [
            getSvgImage(
              "low_carbon_green.svg",
              height: 34.h,
              width: 34.w,
              color: AppColors.greenColor,
            ),
            Spacing.width(4),
            CommonText(
              text: "Carbon footprint rating: 3/5 leaves",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.medium,
              color: AppColors.buttonColor,
            ),
          ],
        ),
        Spacing.height(11),
        Row(
          children: [
            CommonText(
              text: "Source location: ",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.medium,
              color: AppColors.buttonColor,
            ),
            CommonText(
              text: "Central Asia",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
          ],
        ),
        Spacing.height(11),
        Row(
          children: [
            CommonText(
              text: "Product review: ",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.semiBold,
              color: AppColors.buttonColor,
            ),
            Spacing.width(6),
            CustomRatingBar(
              currentRating: profileController.rating2.value,
              onRatingChanged: (rating) {
                setState(() {
                  profileController.rating2.value = rating;
                });
              },
              allowHalfRating: true,
              size: 23.r,
              activeColor: AppColors.darkOrange,
              isReadOnly: true,
              inactiveColor: Colors.transparent,
            ),
            CommonText(
              text: "4.9",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.semiBold,
              color: AppColors.buttonColor,
            ),
            Spacing.width(12),
            Container(
                height: 25.h,
                width: 1.5.w,
                decoration: BoxDecoration(
                  color: AppColors.lightGray,
                )),
            Spacing.width(12),
            CommonText(
              text: "250 kg sold",
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.semiBold,
              color: AppColors.buttonColor,
            ),
          ],
        ),
        Spacing.height(14),
        Divider(color: AppColors.blueLightGray.withOpacity(0.2), height: 1.h),
        Spacing.height(14),
        CommonText(
          text:
              "White onions are a versatile and flavorful ingredient, perfect for cooking and meal preparation. These premium-quality onions are carefully selected for their crisp texture and mild taste.",
          fontSize: AppDimensions.fontXMedium,
          fontWeight: AppFontWeights.normal,
          color: AppColors.buttonColor,
        ),
        Spacing.height(18),
        Divider(color: AppColors.blueLightGray.withOpacity(0.2), height: 1.h),
        Spacing.height(12),
        CommonText(
          text: "Nutrition Information per 100g",
          fontSize: AppDimensions.fontXMedium + 2,
          fontWeight: AppFontWeights.semiBold,
          color: AppColors.buttonColor,
        ),
        Spacing.height(12),
        CommonText(
          text:
              "Energy (kJ)58, Protein (g)0.6, Available carbohydrate (g)2.3, - sugars (g)2.3 , Dietary Fiber (g)0.8, Sodium (mg)1",
          fontSize: AppDimensions.fontXMedium,
          fontWeight: AppFontWeights.normal,
          color: AppColors.buttonColor,
        ),
        Spacing.height(20),
        Spacing.height(12),
        Row(
          children: [
            Obx(() => GestureDetector(
                  onTap: () {
                    profileController.toggleStar();
                  },
                  child: Container(
                    padding: AppDimensions.paddingAllSmall,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.lightGray),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      profileController.isStarred.value
                          ? Icons.star
                          : Icons.star_border,
                      color: AppColors.buttonColor,
                    ),
                  ),
                )),
            Spacing.width(12),
            Container(
              padding: AppDimensions.paddingAllMedium,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30.r),
                border: Border.all(color: AppColors.lightGray),
              ),
              child: Row(
                children: [
                  getSvgImage(
                    "share_image.svg",
                    color: AppColors.buttonColor,
                    height: 30.h,
                    width: 30.w,
                  ),
                  Spacing.width(10),
                  CommonText(
                    text: "Share",
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.buttonColor,
                  ),
                ],
              ),
            ),
            Spacing.width(12),
            Expanded(
              child: CommonButton(
                text: 'Add to Bag',
                fontSize: AppDimensions.fontMedium,
                backgroundColor: AppColors.buttonColor,
                textColor: AppColors.backGroundColor,
                onPressed: () {},
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCustomerReviews() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(
              text: "Customer Reviews",
              fontSize: AppDimensions.fontXLarge32 - 2,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
            Spacer(),
            Obx(() {
              return Row(
                children: [
                  Container(
                    height: 63.h,
                    decoration: BoxDecoration(
                        color: AppColors.lightXXGray,
                        borderRadius: BorderRadius.circular(50.r)),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingSmall - 2,
                          vertical: AppDimensions.paddingSmall - 2),
                      child: Row(
                        children: [
                          CommonButton(
                            text: 'Product Reviews',
                            fontSize: AppDimensions.fontXMedium,
                            textStyle: TextStyle(
                              fontWeight: AppFontWeights.bold,
                              fontSize: AppDimensions.fontXMedium,
                            ),
                            backgroundColor: profileController.selectedReviewTab.value == 'product' ? AppColors.backGroundColor : Colors.transparent,
                            textColor: profileController.selectedReviewTab.value == 'product' ? AppColors.buttonColor : AppColors.blueLightGray,
                            onPressed: () {
                              profileController.selectedReviewTab.value =
                              'product';
                            },
                          ),
                          CommonButton(
                            text: 'CO₂ Review',
                            fontSize: AppDimensions.fontXMedium,
                            textStyle: TextStyle(
                              fontWeight: AppFontWeights.medium,
                              fontSize: AppDimensions.fontXMedium,
                            ),
                            backgroundColor: profileController.selectedReviewTab.value == 'co2'
                                ? AppColors.backGroundColor
                                : Colors.transparent,
                            textColor: profileController.selectedReviewTab.value == 'co2'
                                ? AppColors.buttonColor
                                : AppColors.blueLightGray,
                            onPressed: () {
                              profileController.selectedReviewTab.value = 'co2';
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },)
          ],
        ),
        Spacing.height(50),
        Obx(
          () {
            return Container(
              padding: AppDimensions.paddingAllLarge,
              decoration: BoxDecoration(
                  border: Border.all(color: AppColors.lightGray),
                  borderRadius: BorderRadius.circular(16.r)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CommonText(
                            text: "4.9",
                            fontSize: AppDimensions.fontXLarge32 + 2,
                            fontWeight: AppFontWeights.bold,
                            color: AppColors.buttonColor,
                          ),
                          CommonText(
                            text: "/5",
                            fontSize: AppDimensions.fontXMedium + 2,
                            fontWeight: AppFontWeights.normal,
                            color: AppColors.buttonColor,
                          ),
                        ],
                      ),
                      Spacing.height(4),
                      CommonText(
                        text: "23 Rating: 890 Reviews",
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.blueLightGray,
                      ),
                      Spacing.height(12),
                      CustomRatingBar(
                        currentRating: profileController.rating2.value,
                        onRatingChanged: (rating) {
                          setState(() {
                            profileController.rating2.value = rating;
                          });
                        },
                        allowHalfRating: true,
                        size: 23.r,
                        activeColor:
                            profileController.selectedReviewTab.value ==
                                    'product'
                                ? AppColors.darkOrange
                                : AppColors.pinkMagenta,
                        isReadOnly: true,
                        inactiveColor: Colors.transparent,
                      ),
                    ],
                  ),
                  Spacing.width(24),
                  SizedBox(
                    width: 300.w,
                    child: Column(
                      children: List.generate(5, (index) {
                        return Row(
                          children: [
                            CommonText(
                              text: "${5 - index} star",
                              fontSize: AppDimensions.fontXMedium,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.blueLightGray,
                            ),
                            Spacing.width(12),
                            Expanded(
                              child: LinearProgressIndicator(
                                value: index == 0
                                    ? 0.8
                                    : index == 1
                                        ? 0.6
                                        : 0.2,
                                backgroundColor: Colors.grey[200],
                                valueColor: AlwaysStoppedAnimation(
                                  profileController.selectedReviewTab.value ==
                                          'product'
                                      ? AppColors.darkOrange
                                      : AppColors.pinkMagenta,
                                ),
                              ),
                            ),
                          ],
                        );
                      }),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        Spacing.height(50),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(
              text: "User Reviews",
              fontSize: AppDimensions.fontXLarge,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
            ),
            getSvgImage("top_bottom_arrow.svg",height: 26.h,width: 26.w),

          ],
        ),
        Spacing.height(16),
        Divider(color: AppColors.blueLightGray.withOpacity(0.2), height: 1.h),
        Spacing.height(32),
        Obx(() {
          return Column(
            children:
                List.generate(profileController.reviewList.length, (index) {
              final review = profileController.reviewList[index];
              return _buildReviewItem(
                review['name'],
                review['review'],
                review['rating'].toDouble(),
              );
            }),
          );
        }),
      ],
    );
  }

  Widget _buildReviewItem(String name, String review, double rating) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CommonText(
                text: name,
                fontSize: AppDimensions.fontXLarge - 2,
                fontWeight: AppFontWeights.bold,
                color: AppColors.buttonColor,
              ),
              Spacer(),
              Obx(
                () {
                  return CustomRatingBar(
                    currentRating: rating,
                    onRatingChanged: (rating) {
                      setState(() {
                        profileController.rating2.value = rating;
                      });
                    },
                    allowHalfRating: true,
                    size: 23.r,
                    activeColor:
                        profileController.selectedReviewTab.value == 'product'
                            ? AppColors.darkOrange
                            : AppColors.pinkMagenta,
                    isReadOnly: true,
                    inactiveColor: Colors.transparent,
                  );
                },
              )
            ],
          ),
          Spacing.height(4),
          CommonText(
            text: "2 days ago",
            fontSize: AppDimensions.fontXMedium,
            fontWeight: AppFontWeights.medium,
            color: AppColors.blueLightGray,
          ),
          Spacing.height(8),
          CommonText(
            text: review,
            fontSize: AppDimensions.fontXMedium,
            fontWeight: AppFontWeights.medium,
            color: AppColors.lightXGray1,
          ),
          Spacing.height(25),
          Divider(color: AppColors.blueLightGray.withOpacity(0.2), height: 1.h),
        ],
      ),
    );
  }
}

import 'package:ege_main_app/customer/controller/subscription/subscription_controller.dart';
import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/subscription/subscription_list_screen.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_trending_now_section.dart';
import 'package:ege_main_app/customer/models/subscription/subscribe_plan_request_model.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileSubscriptionScreen extends StatefulWidget {
  const CustomerMobileSubscriptionScreen({super.key});

  @override
  State<CustomerMobileSubscriptionScreen> createState() => _CustomerMobileSubscriptionScreenState();
}

class _CustomerMobileSubscriptionScreenState extends State<CustomerMobileSubscriptionScreen> {
  final SubscriptionController subscriptionController = Get.put(SubscriptionController());
  final CartController cartController = Get.put(CartController());
  final WishListController wishlistController = Get.put(WishListController());
  final RxList<DateTimeRange?> selectedDateRanges = <DateTimeRange?>[].obs;
  final RxBool showSubscriptionList = false.obs;
  final RxString selectedPlanName = ''.obs;
  final RxString selectedStartDate = ''.obs;
  final RxString selectedEndDate = ''.obs;

  @override
  void initState() {
    subscriptionController.getSubscriptionPlans();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            subscriptionController.subscriptionListCheck.value = false;
            showSubscriptionList.value = false;
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        title: AppTexts.subscription,
      ),
      body: Obx(() {
        if (showSubscriptionList.value) {
          return _buildSubscriptionListContent();
        } else {
          return _buildSubscriptionPlansContent();
        }
      }),
    );
  }

  Widget _buildSubscriptionPlansContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Spacing.height(14),
          Obx(() {
            if (subscriptionController.isSubscriptionPlansLoading.value) {
              return Center(
                child: Padding(padding: EdgeInsets.all(50.h), child: CommonLoader()),
              );
            }

            final subscriptionPlans = subscriptionController.subscriptionPlansData.value?.subscriptionPlans;

            if (subscriptionPlans == null || subscriptionPlans.isEmpty) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.all(50.h),
                  child: NoDataFound(message: AppTexts.noSubscriptionPlansAvailable),
                ),
              );
            }

            if (selectedDateRanges.length != subscriptionPlans.length) {
              selectedDateRanges.assignAll(List.filled(subscriptionPlans.length, null));
            }

            return ListView.builder(
              shrinkWrap: true,
              padding: AppDimensions.paddingAllXMedium,
              itemCount: subscriptionPlans.length,
              itemBuilder: (context, index) {
                final plan = subscriptionPlans[index];
                final dateRange = selectedDateRanges[index];

                final startDate = Constant().formatDateTime("${dateRange?.start.toIso8601String()}").split(',')[0];
                final endDate = Constant().formatDateTime("${dateRange?.end.toIso8601String()}").split(',')[0];

                return Padding(
                  padding: AppDimensions.paddingBottomLarge,
                  child: GestureDetector(
                    onTap: () {
                      final dateRange = selectedDateRanges[index];
                      if (dateRange != null) {
                        showSubscriptionList.value = true;
                        selectedPlanName.value = plan.name ?? "";
                        selectedStartDate.value = startDate;
                        selectedEndDate.value = endDate;
                      } else {
                        Constant().showCommonSnackBar(message: AppTexts.pleaseSelectSubscriptionDatesFirst, isError: true);
                      }
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 76.w,
                          height: 86.h,
                          decoration: BoxDecoration(
                            color: subscriptionController.getPlanColor(index),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Center(
                            child: CommonText(
                              text: subscriptionController.getPlanLetter(index),
                              fontSize: 35.sp,
                              fontWeight: AppFontWeights.bold,
                              color: subscriptionController.getPlanTextColor(index),
                            ),
                          ),
                        ),
                        Spacing.width(10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: CommonText(
                                      text: plan.name ?? AppTexts.subscriptionPlan,
                                      fontSize: AppDimensions.fontXMedium - 1.sp,
                                      fontWeight: AppFontWeights.medium,
                                    ),
                                  ),
                                  if (dateRange != null) dateSelection(index: index)
                                ],
                              ),
                              Spacing.height(6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Row(
                                    children: [
                                      Obx(() {
                                        final dateRange = selectedDateRanges[index];
                                        if (dateRange != null) {
                                          return CommonText(
                                            text: "${AppTexts.startDate} : $startDate\n${AppTexts.endDate} : $endDate",
                                            fontSize: AppDimensions.fontSmall - 2.sp,
                                            fontWeight: AppFontWeights.originalBold,
                                            color: AppColors.iconGrayColor,
                                          );
                                        } else {
                                          return dateSelection(index: index);
                                        }
                                      }),
                                    ],
                                  ),
                                  CommonText(
                                    text: "₹${plan.totalPrice?.toStringAsFixed(2) ?? "0.00"}",
                                    fontSize: AppDimensions.fontMedium,
                                    color: AppColors.buttonColor,
                                    fontWeight: AppFontWeights.originalBold,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }),
        ],
      ),
    );
  }

  Widget dateSelection({int index = 0}) {
    return GestureDetector(
      onTap: () async {
        DateTime now = DateTime.now();

        DateTimeRange? picked = await showDateRangePicker(
          context: context,
          firstDate: DateTime(now.year, now.month, now.day),
          lastDate: DateTime(2100),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: Theme.of(context).colorScheme.copyWith(
                      primary: AppColors.pinkMagenta,
                      secondary: AppColors.pinkMagenta,
                      onPrimary: AppColors.backGroundColor,
                      onSecondary: AppColors.backGroundColor,
                    ),
                textButtonTheme: TextButtonThemeData(
                  style: TextButton.styleFrom(foregroundColor: AppColors.buttonColor),
                ),
                textTheme: Theme.of(context).textTheme.copyWith(
                      bodyLarge: TextStyle(color: AppColors.buttonColor),
                      bodyMedium: TextStyle(color: AppColors.buttonColor),
                      labelLarge: TextStyle(color: AppColors.pinkMagenta),
                      labelMedium: TextStyle(color: AppColors.pinkMagenta),
                    ),
                appBarTheme: AppBarTheme(color: AppColors.pinkMagenta),
              ),
              child: child!,
            );
          },
        );

        if (picked != null) {
          if (!mounted) return;
          selectedDateRanges[index] = picked;
        }
      },
      child: getSvgImage(ImagePath.calendarEditSvg, color: AppColors.buttonColor, height: 22.h),
    );
  }

  Widget _buildSubscriptionListContent() {
    return Column(
      children: [
        managePlanBanner(),
        Spacing.height(25),
        Padding(
          padding: AppDimensions.paddingHorizontalMedium,
          child: Row(
            children: [
              CommonText(
                text: selectedPlanName.value,
                fontSize: AppDimensions.fontMedium,
                fontWeight: AppFontWeights.extraBold,
                color: AppColors.buttonColor,
              ),
            ],
          ),
        ),
        Spacing.height(15),
        Padding(
          padding: AppDimensions.paddingHorizontalMedium,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: "${subscriptionController.allSubscriptionProducts.length} Products",
                fontSize: AppDimensions.fontMedium,
                fontWeight: AppFontWeights.extraBold,
                color: AppColors.buttonColor,
              ),
              GestureDetector(
                onTap: () {
                  subscriptionController.isGridView.value = !subscriptionController.isGridView.value;
                },
                child: getSvgImage(ImagePath.more),
              ),
            ],
          ),
        ),
        Spacing.height(15),
        Obx(
          () {
            final List<Map<String, String>> subscriptionProductData = subscriptionController.allSubscriptionProducts.isNotEmpty ? subscriptionController.allSubscriptionProducts.map((product) => {'id': product.product?.id ?? '', 'name': product.product?.name ?? '', 'image': (product.product?.images != null && product.product!.images!.isNotEmpty) ? product.product!.images!.first : '', 'weight': '${product.quantity ?? 1} kg', 'price': (product.product?.pricePerKg != null && product.product!.pricePerKg != 0) ? '₹${product.product!.pricePerKg!.toStringAsFixed(2)}' : '₹${product.price?.toStringAsFixed(2) ?? '0.00'}', 'mrp': product.product?.pricePerKg?.toStringAsFixed(2) ?? '00', 'discount': '00', 'offer': '00', 'rating': product.product?.averageRating?.toString() ?? '0.0', 'isLiked': 'false'}).toList() : <Map<String, String>>[];
            return subscriptionController.isSubscriptionPlansLoading.value
                ? CommonLoader()
                : TrendingNowSection(
                    cartController: cartController,
                    wishlistController: wishlistController,
                    titleText: selectedPlanName.value,
                    isHeader: false,
                    isDurationWidget: false,
                    fontSize: AppDimensions.fontSmall,
                    isGradient: false,
                    isAddToBagLoading: cartController.isAddToCartLoading.value,
                    showAll: false,
                    isGridView: subscriptionController.isGridView.value,
                    isVerticalList: true,
                    searchQuery: '',
                    productsOverride: subscriptionProductData,
                    isShowAddToBag: false,
                    onAddToBag: (product) {
                      if (product['id'] != null && product['id'].toString().isNotEmpty) {
                        cartController.postCartData(productId: (product['id'] ?? ""));
                      }
                    },
                    onFavorite: (product) {
                      if (product['id'] != null && product['id'].toString().isNotEmpty) {
                        final productId = product['id']!;
                        if (product['isLiked'] == 'false') {
                          wishlistController.addToWishlist(productId, onSuccess: (wishlistItemId) {});
                        } else {
                          wishlistController.removeFromWishList(productId: productId ?? '');
                        }
                      }
                    },
                    onSeeAll: () {},
                  );
          },
        ),
        Spacing.height(100),
        Padding(
          padding: AppDimensions.paddingHorizontalXMedium,
          child: Obx(
                () => CommonButton(
              width: double.infinity,
              text: AppTexts.subscribeVitaminAPack,
              isLoading: subscriptionController.isSubscribeLoading.value,
              onPressed: () {
                if (subscriptionController.subscriptionPlansData.value?.subscriptionPlans?.isNotEmpty == true) {
                  final firstPlan = subscriptionController.subscriptionPlansData.value!.subscriptionPlans!.first;

                  final subscriptionRequest = SubscribePlanRequestModel(
                    startDate: selectedStartDate.value.isNotEmpty ? selectedStartDate.value : "2024-03-01",
                    deliveryAddress: "123 Main St, City",
                    pincode: "123456",
                    customerContactNumber: "9876543210",
                    paymentMethod: "cash_on_delivery",
                  );

                  subscriptionController.subscribePlan(
                    requestData: subscriptionRequest,
                    subscriptionsId: firstPlan.id!,
                  );
                } else {
                  Constant().showCommonSnackBar(message: "No subscription plans available", isError: true);
                }
              },
            ),
          ),
        )
      ],
    );
  }

  Widget managePlanBanner() {
    return Obx(() {
      final isPurchasedPlan = subscriptionController.subscriptionPlansData.value?.subscriptionPlans?.any((plan) => plan.purchased == true) ?? false;

      return isPurchasedPlan ? Padding(
        padding: AppDimensions.paddingHorizontalXMedium,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium, vertical: AppDimensions.paddingMedium),
          decoration: BoxDecoration(color: AppColors.buttonColor, borderRadius: BorderRadius.circular(16.r)),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(AppDimensions.paddingSmall),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), shape: BoxShape.circle),
                child: getSvgImage(ImagePath.planCardSvg, height: 30.h, width: 30.w, color: AppColors.backGroundColor),
              ),
              Spacing.width(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CommonText(text: AppTexts.weeklyPlan, color: AppColors.blueLightGray, fontSize: AppDimensions.fontSmall - 3.sp, fontWeight: AppFontWeights.medium),
                    Spacing.height(4),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '₹29.00',
                            style: TextStyle(color: AppColors.backGroundColor, fontSize: AppDimensions.fontMedium, fontWeight: AppFontWeights.medium),
                          ),
                          TextSpan(
                            text: AppTexts.perWeek,
                            style: TextStyle(color: AppColors.backGroundColor, fontSize: AppDimensions.fontMedium, fontWeight: AppFontWeights.medium),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () {},
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingSmall, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColors.backGroundColor,
                    borderRadius: BorderRadius.circular(6.r),
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFD3A244),
                        Color(0xFFF6CF5E),
                        Color(0xFFFAED9B),
                        Color(0xFFCE9E48),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: CommonText(text: AppTexts.managePlan, fontSize: AppDimensions.fontMedium, fontWeight: AppFontWeights.bold, color: AppColors.buttonColor),
                ),
              ),
            ],
          ),
        ),
      ) : SizedBox.shrink();
    });
  }
}

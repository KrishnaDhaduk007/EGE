import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/controller/speech/speech_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/states/no_results_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomerMobileSearchScreen extends StatefulWidget {
  const CustomerMobileSearchScreen({super.key});

  @override
  State<CustomerMobileSearchScreen> createState() => _CustomerMobileSearchScreenState();
}

class _CustomerMobileSearchScreenState extends State<CustomerMobileSearchScreen> {
  final ProductSearchController productSearchController = Get.put(ProductSearchController());
  final WishListController wishlistController = Get.put(WishListController());
  final SpeechController speechController = Get.put(SpeechController());
  final ProfileController profileController = Get.put(ProfileController());

  @override
  void initState() {
    super.initState();

    speechController.setCallbacks(
      onFinalResult: (result) {
        productSearchController.searchValueController.text = result;
        productSearchController.onSearchSubmitted(result);
      },
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      // if (mounted && searchController.searchFocusNode.canRequestFocus) {
      //   searchController.searchFocusNode.requestFocus();
      // }
      productSearchController.getRecentSearches();
    });

    productSearchController.searchValueController.addListener(_onSearchValueChanged);
    productSearchController.searchFocusNode.addListener(_onFocusChanged);
  }

  void _onSearchValueChanged() {
    if (mounted) {
      productSearchController.updateClearButtonVisibility();
    }
  }

  void _onFocusChanged() {
    if (mounted) {
      productSearchController.isSearchFocused.value = productSearchController.searchFocusNode.hasFocus;
      productSearchController.updateClearButtonVisibility();
    }
  }

  @override
  void dispose() {
    productSearchController.searchValueController.removeListener(_onSearchValueChanged);
    productSearchController.searchFocusNode.removeListener(_onFocusChanged);

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        leading: const Icon(Icons.arrow_back, color: AppColors.buttonColor),
        title: AppTexts.search,
        actions: [
          Obx(() => productSearchController.searchText.value.isNotEmpty
              ? IconButton(
                  icon: Container(
                    decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.pinkMagenta),
                    child: Padding(
                      padding: EdgeInsets.all(8.0.r),
                      child: getSvgImage(ImagePath.filterImageSvg, color: AppColors.backGroundColor),
                    ),
                  ),
                  onPressed: _showSortBottomSheet,
                )
              : const SizedBox.shrink()),
          Spacing.width(10),
        ],
      ),
      body: Obx(
        () {
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.all(16.0.r),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.lightGray),
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: TextField(
                    controller: productSearchController.searchValueController,
                    focusNode: productSearchController.searchFocusNode,
                    onChanged: productSearchController.onTextChanged,
                    decoration: InputDecoration(
                      hintText: AppTexts.search,
                      hintStyle: TextStyle(color: AppColors.blueGrey, fontSize: AppDimensions.fontXMedium),
                      prefixIcon: Icon(Icons.search, color: AppColors.lightXGray1),
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (productSearchController.showClearButton.value)
                            IconButton(
                              icon: Icon(Icons.close, color: AppColors.lightXGray1, size: 20.sp),
                              onPressed: productSearchController.clearSearch,
                            ),
                          Obx(() => IconButton(
                                icon: Icon(
                                  speechController.isListening.value ? Icons.mic : Icons.mic,
                                  color: speechController.isListening.value ? AppColors.pinkMagenta : AppColors.buttonColor,
                                  size: 22.sp,
                                ),
                                onPressed: speechController.startVoiceSearch,
                              )),
                        ],
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    ),
                    onSubmitted: productSearchController.onSearchSubmitted,
                    textInputAction: TextInputAction.search,
                  ),
                ),
              ),
              if (productSearchController.hasSearched.value) ...[
                if (productSearchController.searchList.isNotEmpty) ...[
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommonText(
                          text: AppTexts.products,
                          fontSize: AppDimensions.fontXMedium,
                          fontWeight: AppFontWeights.bold,
                          color: AppColors.blueLightGray,
                        ),
                        Spacer(),
                        InkWell(
                          onTap: productSearchController.clearSearchResults,
                          child: Icon(Icons.close, color: AppColors.blueLightGray),
                        )
                      ],
                    ),
                  ),
                  if (productSearchController.isSearchLoading.value) Expanded(child: CommonLoader())
                  else Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        itemCount: productSearchController.searchList.length,
                        itemBuilder: (context, index) {
                          final product = productSearchController.searchList[index];
                          return Padding(
                            padding: EdgeInsets.all(12.r),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8.r),
                                  child: Image.network(
                                    product.images?.isNotEmpty == true ? product.images!.first : 'https://via.placeholder.com/60',
                                    width: 70.w,
                                    height: 70.h,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        width: 70.w,
                                        height: 70.h,
                                        color: AppColors.blueGrey,
                                        child: Icon(Icons.image_not_supported, color: Colors.grey[600]),
                                      );
                                    },
                                  ),
                                ),
                                Spacing.width(12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CommonText(
                                        text: product.name ?? '-',
                                        fontSize: AppDimensions.fontMedium,
                                        fontWeight: AppFontWeights.medium,
                                        color: AppColors.buttonColor,
                                      ),
                                      Spacing.height(8),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Obx(() {
                                            final customerType = profileController.profileData.value?.customerType ?? ApiParams.b2b;
                                            final price = Constant.calculatePriceByCustomerType(
                                              customerType: customerType,
                                              pricePerKg: product.pricePerKg ?? 0,
                                              retailMarkupPercent: product.retailMarkupPercent ?? 0,
                                            );
                                            return CommonText(
                                              text: '₹${price.toStringAsFixed(0)} ${AppTexts.perKg}',
                                              fontSize: AppDimensions.fontMedium,
                                              fontWeight: AppFontWeights.bold,
                                            );
                                          }),
                                          InkWell(
                                            child: Icon(
                                              product.isLiked == true ? Icons.favorite : Icons.favorite_border,
                                              size: 23.sp,
                                              color: product.isLiked == true ? AppColors.pinkMagenta : AppColors.blueGrey,
                                            ),
                                            onTap: () {
                                              if (product.isLiked == true) {
                                                wishlistController.removeFromWishList(productId: product.id);
                                                product.isLiked = false;
                                                productSearchController.searchList.refresh();
                                              } else {
                                                wishlistController.addToWishlist(product.id ?? '', onSuccess: (wishlistItemId) {
                                                  product.isLiked = true;
                                                  productSearchController.searchList.refresh();
                                                });
                                              }
                                            },
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    )
                ] else if (productSearchController.isSearchLoading.value) Expanded(child: Center(child: CommonLoader()))
                else Padding(
                    padding: EdgeInsets.only(top: 35.0.h),
                    child: NoResultsWidget(
                      searchText: productSearchController.searchValueController.text,
                      onTryAnotherKeyword: () {
                        productSearchController.clearSearch();
                        productSearchController.searchFocusNode.unfocus();
                      },
                    ),
                  ),
              ] else if (productSearchController.isSearchLoading.value) ...[
                Expanded(child: Center(child: CommonLoader())),
              ] else if (productSearchController.isRecentSearchesLoading.value) ...[
                Expanded(child: Center(child: CommonLoader())),
              ] else if (productSearchController.recentSearchesList.isNotEmpty) ...[
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0.w),
                  child: Row(
                    children: [
                      CommonText(text: AppTexts.recent, fontSize: AppDimensions.fontXMedium, fontWeight: AppFontWeights.bold),
                      Spacer(),
                      InkWell(
                        onTap: () {
                          productSearchController.deleteAllRecentSearches();
                        },
                        child: CommonText(text: AppTexts.delete, fontSize: AppDimensions.fontXMedium, fontWeight: AppFontWeights.medium, color: AppColors.blueLightGray),
                      ),
                    ],
                  ),
                ),
                Spacing.height(15),
                Expanded(
                  child: ListView.builder(
                    itemCount: productSearchController.recentSearchesList.length,
                    itemBuilder: (context, index) {
                      final recentTerm = productSearchController.recentSearchesList[index];
                      return InkWell(
                        onTap: () => productSearchController.onRecentSearchTap(recentTerm.term ?? ''),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 7.h),
                          child: Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 4.h),
                                child: Icon(Icons.access_time, color: AppColors.blueLightGray, size: 20.sp),
                              ),
                              Spacing.width(8),
                              Expanded(child: CommonText(text: recentTerm.term ?? '-', fontSize: AppDimensions.fontMedium)),
                              Obx(() => InkWell(
                                    child: productSearchController.deletingRecentSearchId.value == recentTerm.id && productSearchController.isDeleteRecentSearchLoading.value ? CommonLoader() : Icon(Icons.close, color: AppColors.blueLightGray, size: 20.sp),
                                    onTap: () => productSearchController.removeRecentSearch(index),
                                  ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ] else ...[
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search, size: 64.sp, color: AppColors.blueLightGray),
                        Spacing.height(16),
                        CommonText(
                          text: AppTexts.startTypingToSearch,
                          fontSize: AppDimensions.fontXMedium + 2.sp,color: AppColors.blueGrey
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.8),
              decoration: BoxDecoration(
                color: AppColors.backGroundColor,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(20.r), topRight: Radius.circular(20.r)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(20.r),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Icon(Icons.close, color: AppColors.blueLightGray, size: 24.sp),
                          ),
                          Spacer(),
                          CommonText(text: AppTexts.sortBy, fontSize: AppDimensions.fontMedium, fontWeight: AppFontWeights.bold),
                          Spacer(),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        for (int i = 0; i < productSearchController.sortOptions.length; i++) ...[
                          _buildSortOption(productSearchController.sortOptions[i], setModalState),
                          if (i < productSearchController.sortOptions.length - 1) Divider(color: AppColors.lightXGray),
                        ]
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0.h),
                      child: CommonButton(
                          width: double.infinity,
                          text: AppTexts.save,
                          onPressed: () {
                            productSearchController.searchWithSort(productSearchController.searchValueController.text);
                            Get.back();
                            productSearchController.searchFocusNode.unfocus();
                          }),
                    ),
                    SizedBox(height: MediaQuery.of(context).padding.bottom + 20),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSortOption(String title, StateSetter setModalState) {
    return Obx(() {
      bool isSelected = productSearchController.selectedSortOption.value == title;

      return GestureDetector(
        onTap: () {
          setModalState(() {
            productSearchController.updateSortOption(title);
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(text: title, fontSize: AppDimensions.fontMedium, fontWeight: AppFontWeights.medium, color: AppColors.buttonColor),
              Container(
                width: 20.w,
                height: 20.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: isSelected ? Color(0xFF1A2B47) : AppColors.blueLightGray, width: 1.w),
                ),
                child: isSelected ? Icon(Icons.circle, size: 12.sp, color: AppColors.buttonColor) : null,
              ),
            ],
          ),
        ),
      );
    });
  }
}

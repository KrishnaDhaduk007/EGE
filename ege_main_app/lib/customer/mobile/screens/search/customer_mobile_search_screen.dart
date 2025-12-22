import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/subscription/customer_mobile_subscription_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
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
  final ProductSearchController searchController = Get.put(ProductSearchController());
  final WishListController wishlistController = Get.put(WishListController());

  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     searchController.searchFocusNode.requestFocus();
  //   });
  //
  //   searchController.searchValueController.addListener(() {
  //     searchController.updateClearButtonVisibility();
  //   });
  //
  //   searchController.searchFocusNode.addListener(() {
  //     searchController.isSearchFocused.value = searchController.searchFocusNode.hasFocus;
  //
  //     searchController.updateClearButtonVisibility();
  //   });
  // }
  //
  // @override
  // void dispose() {
  //   searchController.searchValueController.dispose();
  //   searchController.searchFocusNode.dispose();
  //
  //   searchController.dispose();
  //   super.dispose();
  // }
  void _onSearchValueChanged() {
    if (mounted) {
      searchController.updateClearButtonVisibility();
    }
  }

  void _onFocusChanged() {
    if (mounted) {
      searchController.isSearchFocused.value = searchController.searchFocusNode.hasFocus;
      searchController.updateClearButtonVisibility();
    }
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && searchController.searchFocusNode.canRequestFocus) {
        searchController.searchFocusNode.requestFocus();
      }
      searchController.getRecentSearches();
    });

    searchController.searchValueController.addListener(_onSearchValueChanged);
    searchController.searchFocusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    searchController.searchValueController.removeListener(_onSearchValueChanged);
    searchController.searchFocusNode.removeListener(_onFocusChanged);

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        showGradient: true,
        leading: const Icon(Icons.arrow_back, color: AppColors.buttonColor),
        title: "Search",
        actions: [
          IconButton(
            icon: Container(
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.pinkMagenta
              ),
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: getSvgImage("filter_image.svg", color: AppColors.backGroundColor),
              ),
            ),
            onPressed: _showSortBottomSheet,
          ),
          Spacing.width(10),
        ],
      ),
      body: Obx(
        () {
          return Column(
            children: [
              Spacing.height(14),
              InkWell(
                  onTap: () {
                    Get.to(()=> CustomerMobileSubscriptionScreen());
                  },
                  child: Text("Subscription")),
              Spacing.height(14),
              Padding(
                padding: EdgeInsets.all(16.0.r),
                child: Container(
                  decoration: BoxDecoration(
                    // color: Colors.grey[100],
                    border: Border.all(color: AppColors.lightGray),
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: TextField(
                    controller: searchController.searchValueController,
                    focusNode: searchController.searchFocusNode,
                    decoration: InputDecoration(
                      hintText: AppTexts.search,
                      hintStyle: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 16,
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.grey[600],
                      ),
                      suffixIcon: searchController.showClearButton.value
                          ? IconButton(
                              icon: Icon(
                                Icons.close,
                                color: Colors.grey[600],
                                size: 20,
                              ),
                              onPressed: searchController.clearSearch,
                            )
                          : SizedBox(),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    onSubmitted: searchController.onSearchSubmitted,
                    textInputAction: TextInputAction.search,
                  ),
                ),
              ),

              if (searchController.hasSearched.value) ...[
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
                        onTap: searchController.clearSearchResults,
                        child: const Icon(Icons.close, color: AppColors.blueLightGray),
                      )
                    ],
                  ),
                ),
                if (searchController.isSearchLoading.value)
                  SizedBox(height:100,child: CommonLoader())
                else if (searchController.searchList.isNotEmpty)
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      itemCount: searchController.searchList.length,
                      itemBuilder: (context, index) {
                        final product = searchController.searchList[index];
                        return Padding(
                          padding: EdgeInsets.all(12.r),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8.r),
                                child: Image.network(
                                  product.images?.isNotEmpty == true ? product.images!.first : 'https://via.placeholder.com/60', width: 70.w, height: 70.h, fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(width: 70.w, height: 70.h, color: AppColors.blueGrey, child: Icon(Icons.image_not_supported, color: Colors.grey[600]),);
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
                                      fontWeight: AppFontWeights.medium,color: AppColors.buttonColor,
                                    ),
                                    Spacing.height(8),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        CommonText(
                                          text: '₹${product.displayPrice ?? 0} per kg',
                                          fontSize: AppDimensions.fontMedium,
                                          fontWeight: AppFontWeights.bold,
                                        ),
                                        /// temp
                                        // InkWell(
                                        //   child: Icon(
                                        //     product.isLiked == true ? Icons.favorite : Icons.favorite_border,
                                        //     size: 23.sp,
                                        //     color: product.isLiked == true ? AppColors.pinkMagenta : AppColors.blueGrey,
                                        //   ),
                                        //   onTap: () {
                                        //     print("Product ID: ${product.id}");
                                        //     print("Product isLiked: ${product.isLiked}");
                                        //
                                        //     if (product.isLiked == true) {
                                        //       final wishlistItem = wishlistController.wishlistItems.firstWhereOrNull((item) => item.product?.id == product.id);
                                        //         print("Removing from wishlist with ID: $${wishlistItem?.id}");
                                        //         wishlistController.removeFromWishlist(wishlistItem?.id ?? "");
                                        //
                                        //     } else {
                                        //       print("Adding to wishlist product ID: ${product.id}");
                                        //       wishlistController.addToWishlist(product.id ?? '');
                                        //     }
                                        //   },
                                        // )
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
                else
                  // No results found
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off, size: 64.sp, color: AppColors.blueGrey),
                          Spacing.height(16),
                          CommonText(text: AppTexts.noResults, fontSize: AppDimensions.fontXMedium, color: AppColors.blueLightGray),
                          Spacing.height(8),
                          CommonText(text: AppTexts.trySearchingWithDifferentKeywords, fontSize: AppDimensions.fontSmall, color: AppColors.blueLightGray),
                        ],
                      ),
                    ),
                  ),
              ] else if (searchController.isSearchLoading.value) ...[
                Expanded(
                  child: Center(
                    child: CommonLoader(),
                  ),
                ),
              ] else if (searchController.isRecentSearchesLoading.value) ...[
                Expanded(
                  child: Center(
                    child: CommonLoader(),
                  ),
                ),
              ] else if (searchController.recentSearchesList.isNotEmpty) ...[
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0.w),
                  child: Row(
                    children: [
                      CommonText(text: AppTexts.recent, fontSize: AppDimensions.fontXMedium, fontWeight: AppFontWeights.bold),
                      Spacer(),
                      InkWell(
                        onTap: () {
                          searchController.deleteAllRecentSearches();
                        },
                        child: CommonText(text: AppTexts.delete, fontSize: AppDimensions.fontXMedium, fontWeight: AppFontWeights.medium, color: AppColors.blueLightGray),
                      ),
                    ],
                  ),
                ),
                Spacing.height(15),
                Expanded(
                  child: ListView.builder(
                    itemCount: searchController.recentSearchesList.length,
                    itemBuilder: (context, index) {
                      final recentTerm = searchController.recentSearchesList[index];
                      return InkWell(
                        onTap: () => searchController.onRecentSearchTap(recentTerm.term ?? ''),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 7.h),
                          child: Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 4.h),
                                child: Icon(
                                  Icons.access_time,
                                  color: Colors.grey[400],
                                  size: 20,
                                ),
                              ),
                              Spacing.width(8),
                              Expanded(child: CommonText(text: recentTerm.term ?? '-', fontSize: AppDimensions.fontMedium),),
                              Obx(() => InkWell(
                                child: searchController.deletingRecentSearchId.value == recentTerm.id && searchController.isDeleteRecentSearchLoading.value 
                                    ? CommonLoader() 
                                    : Icon(Icons.close, color: AppColors.blueLightGray, size: 20.sp),
                                onTap: () => searchController.removeRecentSearch(index),
                              )),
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
                        Icon(
                          Icons.search,
                          size: 64.sp,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          AppTexts.startTypingToSearch,
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColors.blueGrey,
                          ),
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

  String selectedSortOption = AppTexts.ecoFriendly;

  final List<String> sortOptions = [
    'Eco-Friendly',
    'Organic',
    'Highest Price',
    'Lowest price',
    'Most Purchases',
  ];

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.8,
              ),
              decoration: BoxDecoration(
                color:AppColors.backGroundColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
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
                            child: Icon(
                              Icons.close,
                              color: AppColors.blueLightGray,
                              size: 24,
                            ),
                          ),
                          Spacer(),
                          CommonText(
                            text: AppTexts.sortBy,
                            fontSize: AppDimensions.fontMedium,
                            fontWeight: AppFontWeights.bold,
                          ),
                          Spacer(),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        for (int i = 0; i < sortOptions.length; i++) ...[
                          _buildSortOption(sortOptions[i], setModalState),
                          if (i < sortOptions.length - 1)
                            Divider(color: AppColors.lightXGray),
                        ]
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0.h),
                      child: CommonButton(
                          width: double.infinity,
                          text: AppTexts.save,
                          onPressed: () {
                            Get.back();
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
    bool isSelected = selectedSortOption == title;

    return GestureDetector(
      onTap: () {
        setModalState(() {
          selectedSortOption = title;
        });
        setState(() {
          selectedSortOption = title;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(
              text: title,
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.medium,
              color: AppColors.buttonColor,
            ),
            Container(
              width: 20.w,
              height: 20.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? Color(0xFF1A2B47) : AppColors.blueLightGray,
                  width: 1,
                ),
                // color: isSelected ? Color(0xFF1A2B47) : Colors.transparent,
              ),
              child: isSelected
                  ? Icon(
                      Icons.circle,
                      size: 12,
                      color: AppColors.buttonColor,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

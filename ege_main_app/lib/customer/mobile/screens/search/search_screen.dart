import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final ProductSearchController searchController = Get.put(ProductSearchController());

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
        leading: const Icon(Icons.arrow_back, color: AppColors.buttonColor),
        title: "Search",
        actions: [
          // Obx(
          //   () {
          //     return (searchController.hasSearched.value)
          //         ? IconButton(
          //             icon: const Icon(Icons.close, color: Colors.black),
          //             onPressed: searchController.clearSearchResults,
          //           )
          //         : IconButton(
          //             icon: getSvgImage("filter_image.svg"),
          //             onPressed: () {
          //               print('Filter/Settings pressed');
          //             },
          //           );
          //   },
          // ),
          IconButton(
            icon: getSvgImage("filter_image.svg"),
            onPressed: () {
              _showSortBottomSheet();
              print('Filter/Settings pressed');
            },
          ),
        ],
      ),
      body: Obx(
        () {
          return Column(
            children: [
              // Search Bar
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
                      hintText: 'Search',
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
                        text: "Products",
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

                // Search Results List
                if (searchController.searchResults.isNotEmpty)
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      itemCount: searchController.searchResults.length,
                      itemBuilder: (context, index) {
                        final result = searchController.searchResults[index];
                        return ListTile(
                          contentPadding: EdgeInsets.all(12.r),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: Image.network(
                              result.imageUrl,
                              width: 60.w,
                              height: 60.h,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 60.w,
                                  height: 60.h,
                                  color: Colors.grey[300],
                                  child: Icon(
                                    Icons.image_not_supported,
                                    color: Colors.grey[600],
                                  ),
                                );
                              },
                            ),
                          ),
                          subtitle: CommonText(
                            text: result.price,
                            fontSize: AppDimensions.fontXMedium,
                            fontWeight: AppFontWeights.bold,
                          ),
                          title: CommonText(
                            text: result.title,
                            fontSize: AppDimensions.fontXMedium,
                            fontWeight: AppFontWeights.bold,
                          ),
                          trailing: Icon(
                            Icons.favorite_border,
                            color: Colors.grey[400],
                            size: 20,
                          ),
                          onTap: () {
                            // Handle item tap
                            print('Tapped on: ${result.title}');
                          },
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
                          Icon(
                            Icons.search_off,
                            size: 64,
                            color: Colors.grey[300],
                          ),
                          const SizedBox(height: 16),
                          CommonText(
                            text: 'No results found',
                            fontSize: AppDimensions.fontXMedium,
                            color: AppColors.blueLightGray,
                          ),
                          const SizedBox(height: 8),
                          CommonText(
                            text: 'Try searching with different keywords',
                            fontSize: AppDimensions.fontSmall,
                            color: AppColors.blueLightGray,
                          ),
                        ],
                      ),
                    ),
                  ),
              ] else if (searchController.recentSearches.isNotEmpty) ...[
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0.w),
                  child: Row(
                    children: [
                      CommonText(
                        text: "Recent",
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                      Spacer(),
                      InkWell(
                        onTap: searchController.clearAllRecentSearches,
                        child: CommonText(
                          text: "Delete",
                          fontSize: AppDimensions.fontXMedium,
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.blueLightGray,
                        ),
                      ),
                    ],
                  ),
                ),
                Spacing.height(15),
                Expanded(
                  child: ListView.builder(
                    itemCount: searchController.recentSearches.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () => searchController.onRecentSearchTap(searchController.recentSearches[index]),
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
                              CommonText(
                                text: searchController.recentSearches[index],
                                fontSize: AppDimensions.fontMedium,
                              ),
                              Spacer(),
                              InkWell(
                                child: Icon(
                                  Icons.close,
                                  color: Colors.grey[400],
                                  size: 20,
                                ),
                                onTap: () => searchController.removeRecentSearch(index),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ] else ...[
                // Empty state when no recent searches
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search,
                          size: 64,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Start typing to search',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[500],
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

  String selectedSortOption = 'Eco-Friendly';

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
              // Add constraints to prevent overflow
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
                    Container(
                      margin: EdgeInsets.only(top: 12.h),
                      width: 40.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: AppColors.blueLightGray,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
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
                            text: 'Sort By',
                            fontSize: AppDimensions.fontMedium,
                            fontWeight: AppFontWeights.bold,
                          ),
                          Spacer(),
                        ],
                      ),
                    ),
                    // Column(
                    //   children: sortOptions.map((option) => _buildSortOption(option, setModalState)).toList(),
                    // ),
                    Column(
                      children: [
                        for (int i = 0; i < sortOptions.length; i++) ...[
                          _buildSortOption(sortOptions[i], setModalState),
                          if (i < sortOptions.length - 1) // Don't add divider after last item
                            Divider(
                              height: 1,
                              thickness: 1,
                              color: AppColors.blueLightGray,
                              indent: 20,
                              endIndent: 20,
                            ),
                        ]
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0.h),
                      child: CommonButton(
                          width: double.infinity,
                          text: 'Save',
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
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(
              text: title,
              fontSize: AppDimensions.fontXMedium,
              fontWeight: AppFontWeights.medium,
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

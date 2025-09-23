import 'package:ege_main_app/customer/controller/favorite/favorite_controller.dart';
import 'package:ege_main_app/customer/controller/home/home_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/wishlish/filter_bottom_sheet.dart';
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

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final FavoriteController favoriteController = Get.put(FavoriteController());
  final HomeController homeController = Get.put(HomeController());

  @override
  void initState() {
    // TODO: implement initState
    favoriteController.productListCheck.value = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        // leading: getSvgImage("app_bar_logo.svg"),
        leading: InkWell(
          splashColor: AppColors.transparent,
          onTap: () {},
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        title: "Subscription",
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: AppDimensions.paddingAllMedium,
              child: Container(
                decoration: BoxDecoration(
                  // color: Colors.grey[100],
                  border: Border.all(color: AppColors.lightGray),
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: TextField(
                  controller: favoriteController.searchController,
                  focusNode: favoriteController.searchFocusNode,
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
                    // suffixIcon: favoriteController.showClearButton.value
                    //     ? IconButton(
                    //   icon: Icon(
                    //     Icons.close,
                    //     color: Colors.grey[600],
                    //     size: 20,
                    //   ),
                    //   onPressed: searchController.clearSearch,
                    // )
                    //     : SizedBox(),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  // onSubmitted: favoriteController.onSearchSubmitted,
                  textInputAction: TextInputAction.search,
                ),
              ),
            ),
            Spacing.height(10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              child: Row(
                children: favoriteController.filters.asMap().entries.map((entry) {
                  int index = entry.key;
                  var filter = entry.value;
                  return Padding(
                    padding: EdgeInsets.only(right: 8.0.w),
                    child: Obx(() => FilterButton(
                          label: filter['label'],
                          icon: filter['icon'],
                          isHighlighted: favoriteController.selectedFilterIndex.value == index,
                          onTap: () {
                            print("index==>${index}");

                            if (index == 1) {
                              _showSortBottomSheet();
                            } else if (index == 3) {
                              _showFilterBottomSheet(context);
                            }
                            favoriteController.selectedFilterIndex.value = index;
                          },
                        )),
                  );
                }).toList(),
              ),
            ),
            Spacing.height(10),
            Padding(
              padding: AppDimensions.paddingHorizontalMedium,
              child: Row(
                children: [
                  CommonText(
                    text: '45 Products',
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: FontWeight.bold,
                  ),
                  Spacer(),
                  Obx(
                    () {
                      return InkWell(
                        splashColor: AppColors.transparent,
                        onTap: () {
                          favoriteController.productListCheck.value = !favoriteController.productListCheck.value;
                          print("object====>${favoriteController.productListCheck.value}");
                        },
                        child: favoriteController.productListCheck.value ? getSvgImage("layout_list.svg") : getSvgImage("more.svg"),
                      );
                    },
                  )
                ],
              ),
            ),
            Spacing.height(5),
            Obx(
              () {
                return favoriteController.productListCheck.value
                    ? ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        itemCount: 3,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 15.h),
                            child: Container(
                              padding: AppDimensions.paddingHorizontalLarge,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Image container with desired height
                                  Container(
                                    height: 88.h, // Adjust this height as needed
                                    width: 88.w, // Adjust width as needed
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8.r),
                                      color: Colors.grey[200],
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8.r),
                                      child: Image.network(
                                        "https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop",
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            color: Colors.grey[300],
                                            child: const Icon(Icons.error),
                                          );
                                        },
                                      ),
                                    ),
                                  ),

                                  Spacing.width(12),
                                  // Content section
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        CommonText(
                                          text: 'Asian Greens',
                                          fontSize: AppDimensions.fontXMedium,
                                          fontWeight: AppFontWeights.medium,
                                        ),
                                        Spacing.height(5),
                                        CommonText(
                                          text: "\$6.20 per kg",
                                          fontSize: AppDimensions.fontXMedium,
                                          fontWeight: AppFontWeights.bold,
                                        ),
                                        Spacing.height(5),
                                      ],
                                    ),
                                  ),
                                  // Favorite icon
                                  Icon(
                                    Icons.favorite_border,
                                    color: Colors.grey[400],
                                    size: 20,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                    : Padding(
                        padding: AppDimensions.paddingAllLarge,
                        child:SizedBox()
                        /// N. Hide

                        // GridView.builder(
                        //   shrinkWrap: true,
                        //   physics: NeverScrollableScrollPhysics(),
                        //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        //     crossAxisCount: 2,
                        //     crossAxisSpacing: 25.w,
                        //     mainAxisSpacing: 25.h,
                        //     childAspectRatio: 0.63,
                        //   ),
                        //   itemCount: homeController.products.length,
                        //   itemBuilder: (context, index) {
                        //     return RecommendedProductCard(
                        //       product: homeController.products[index],
                        //       onFavoriteToggle: () {
                        //         setState(() {
                        //           homeController.products[index].isFavorite = !homeController.products[index].isFavorite;
                        //         });
                        //       },
                        //     );
                        //   },
                        // ),
                      );
              },
            ),
            Spacing.height(20),
          ],
        ),
      ),
    );
  }

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.transparent,
      isScrollControlled: true, // Add this line
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              // Add constraints to prevent overflow
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.8,
              ),
              decoration: BoxDecoration(
                color: AppColors.backGroundColor,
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
                        for (int i = 0; i < favoriteController.sortOptions.length; i++) ...[
                          _buildSortOption(favoriteController.sortOptions[i], setModalState),
                          if (i < favoriteController.sortOptions.length - 1) // Don't add divider after last item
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

  void _showFilterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      builder: (context) => const FilterBottomSheet(),
    ).then((result) {
      // Handle the returned filter results
      if (result != null) {
        print('Selected filters: $result');
        // You can process the selected filters here
      }
    });
  }

  Widget _buildSortOption(String title, StateSetter setModalState) {
    bool isSelected = favoriteController.selectedSortOption == title;

    return GestureDetector(
      onTap: () {
        setModalState(() {
          favoriteController.selectedSortOption = title;
        });
        setState(() {
          favoriteController.selectedSortOption = title;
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

class FilterButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool isHighlighted;
  final VoidCallback onTap;

  const FilterButton({
    super.key,
    required this.label,
    this.icon,
    this.isHighlighted = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: isHighlighted ? AppColors.darkOrange : AppColors.borderColor,
        ),
        foregroundColor: AppColors.backGroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      ),
      onPressed: onTap,
      child: Row(
        children: [
          CommonText(
            text: label,
            color: isHighlighted ? AppColors.darkOrange : AppColors.buttonColor,
            fontSize: AppDimensions.fontSmall,
            fontWeight: AppFontWeights.medium,
          ),
          if (icon != null) ...[
            Spacing.width(4),
            Padding(
              padding: EdgeInsets.only(top: 4.h),
              child: Icon(
                icon,
                size: 20,
                color: isHighlighted ? AppColors.darkOrange : AppColors.buttonColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// // // import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
// // // import 'package:ege_main_app/customer/widgets/common_text.dart';
// // // import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// // // import 'package:ege_main_app/utils/colors.dart';
// // // import 'package:ege_main_app/utils/constant.dart';
// // // import 'package:flutter/material.dart';
// // // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // // import 'package:get/get.dart';
// // //
// // // class WishlistFilterBar extends StatelessWidget {
// // //   final WishListController wishListController = Get.put(WishListController());
// // //
// // //   WishlistFilterBar({super.key});
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Obx(() => Row(
// // //       mainAxisAlignment: MainAxisAlignment.start,
// // //       children: List.generate(wishListController.filters.length, (index) {
// // //         bool isSelected = wishListController.selectedIndex.value == index;
// // //
// // //         return Padding(
// // //           padding: EdgeInsets.only(right: AppDimensions.paddingSmall),
// // //           child: GestureDetector(
// // //             onTap: () {
// // //               wishListController.selectedIndex.value = index;
// // //             },
// // //             child: Container(
// // //               padding: EdgeInsets.symmetric(
// // //                 horizontal: AppDimensions.paddingMedium,
// // //                 vertical: AppDimensions.paddingMedium - 4,
// // //               ),
// // //               decoration: BoxDecoration(
// // //                 color: AppColors.backGroundColor,
// // //                 borderRadius: BorderRadius.circular(40.r),
// // //                 border: Border.all(
// // //                   color: isSelected
// // //                       ? AppColors.darkOrange
// // //                       : AppColors.lightGray,
// // //                   width: 1,
// // //                 ),
// // //               ),
// // //               child: Row(
// // //                 mainAxisSize: MainAxisSize.min,
// // //                 children: [
// // //                   CommonText(
// // //                     text: wishListController.filters[index],
// // //                     fontSize: AppDimensions.fontMedium,
// // //                     fontWeight: AppFontWeights.medium,
// // //                     color: isSelected
// // //                         ? AppColors.darkOrange
// // //                         : AppColors.buttonColor,
// // //                   ),
// // //                   if (index != 0) ...[
// // //                     Spacing.width(14),
// // //                     Icon(
// // //                       Icons.keyboard_arrow_down_outlined,
// // //                       size: 20.sp,
// // //                       color: isSelected
// // //                           ? AppColors.darkOrange
// // //                           : AppColors.buttonColor,
// // //                     ),
// // //                   ]
// // //                 ],
// // //               ),
// // //             ),
// // //           ),
// // //         );
// // //       }),
// // //     ));
// // //   }
// // // }
// // //
// // //
// // // class TapOffsetPopupMenuPage extends StatelessWidget {
// // //   const TapOffsetPopupMenuPage({super.key});
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: AppBar(title: const Text("Tap to Show Popup Menu")),
// // //       body: GestureDetector(
// // //         behavior: HitTestBehavior.opaque,
// // //         onTapDown: (TapDownDetails details) {
// // //           final tapPosition = details.globalPosition;
// // //           _showPopupMenu(context, tapPosition);
// // //         },
// // //         child: const Center(
// // //           child: Text(
// // //             'Tap anywhere to open a popup menu at that position.',
// // //             textAlign: TextAlign.center,
// // //             style: TextStyle(fontSize: 18),
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // //
// // //   void _showPopupMenu(BuildContext context, Offset offset) async {
// // //     final selected = await showMenu(
// // //       context: context,
// // //       position: RelativeRect.fromLTRB(
// // //         offset.dx,
// // //         offset.dy + 13,
// // //         offset.dx,
// // //         offset.dy,
// // //       ),
// // //       items: [
// // //         const PopupMenuItem<int>(value: 1, child: Text("Option 1")),
// // //         const PopupMenuItem<int>(value: 2, child: Text("Option 2")),
// // //         const PopupMenuItem<int>(value: 3, child: Text("Option 3")),
// // //       ],
// // //     );
// // //
// // //     if (selected != null) {
// // //       ScaffoldMessenger.of(context).showSnackBar(
// // //         SnackBar(content: Text("Selected Option $selected")),
// // //       );
// // //     }
// // //   }
// // // }
// // //
// // import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
// // import 'package:ege_main_app/customer/widgets/common_text.dart';
// // import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// // import 'package:ege_main_app/utils/colors.dart';
// // import 'package:ege_main_app/utils/constant.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:get/get.dart';
// //
// // class WishlistFilterBar extends StatelessWidget {
// //   final WishListController wishListController = Get.put(WishListController());
// //
// //   WishlistFilterBar({super.key});
// //
// //   void _showPopupMenu(BuildContext context, Offset offset, int index) async {
// //     final selected = await showMenu(
// //       context: context,
// //       // position: RelativeRect.fromLTRB(
// //       //   offset.dx,
// //       //   offset.dy + 10,
// //       //   offset.dx,
// //       //   offset.dy,
// //       // ),
// //       position: RelativeRect.fromLTRB(
// //         offset.dx - 60,
// //         offset.dy + 30,
// //         offset.dx,
// //         offset.dy,
// //       ),
// //       items: const [
// //         PopupMenuItem<int>(value: 1, child: Text("Option 1")),
// //         PopupMenuItem<int>(value: 2, child: Text("Option 2")),
// //         PopupMenuItem<int>(value: 3, child: Text("Option 3")),
// //       ],
// //     );
// //
// //     if (selected != null) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text("Filter ${index + 1} selected option $selected")),
// //       );
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Obx(() => Row(
// //       mainAxisAlignment: MainAxisAlignment.start,
// //       children: List.generate(wishListController.filters.length, (index) {
// //         bool isSelected = wishListController.selectedIndex.value == index;
// //
// //         return Padding(
// //           padding: EdgeInsets.only(right: AppDimensions.paddingSmall),
// //           child: GestureDetector(
// //             onTap: () {
// //               wishListController.selectedIndex.value = index;
// //             },
// //             child: Container(
// //               padding: EdgeInsets.symmetric(
// //                 horizontal: AppDimensions.paddingMedium,
// //                 vertical: AppDimensions.paddingMedium - 4,
// //               ),
// //               decoration: BoxDecoration(
// //                 color: AppColors.backGroundColor,
// //                 borderRadius: BorderRadius.circular(40.r),
// //                 border: Border.all(
// //                   color: isSelected
// //                       ? AppColors.darkOrange
// //                       : AppColors.lightGray,
// //                   width: 1,
// //                 ),
// //               ),
// //               child: Row(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   CommonText(
// //                     text: wishListController.filters[index],
// //                     fontSize: AppDimensions.fontMedium,
// //                     fontWeight: AppFontWeights.medium,
// //                     color: isSelected
// //                         ? AppColors.darkOrange
// //                         : AppColors.buttonColor,
// //                   ),
// //                   if (index != 0) ...[
// //                     Spacing.width(14),
// //                     GestureDetector(
// //                       onTapDown: (details) {
// //                         _showPopupMenu(context, details.globalPosition, index);
// //                       },
// //                       child: Icon(
// //                         Icons.keyboard_arrow_down_outlined,
// //                         size: 20.sp,
// //                         color: isSelected
// //                             ? AppColors.darkOrange
// //                             : AppColors.buttonColor,
// //                       ),
// //                     ),
// //                   ]
// //                 ],
// //               ),
// //             ),
// //           ),
// //         );
// //       }),
// //     ));
// //   }
// // }
// import 'package:ege_main_app/customer/controller/wishlist/wishlist_controller.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class WishlistFilterBar extends StatelessWidget {
//   final WishListController wishListController = Get.put(WishListController());
//
//   WishlistFilterBar({super.key});
//
//   void _showPopupMenu(BuildContext context, Offset offset, int index) async {
//     final selected = await showMenu<int>(
//       context: context,
//       position: RelativeRect.fromLTRB(
//         offset.dx - 60,
//         offset.dy + 30,
//         offset.dx,
//         offset.dy,
//       ),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16.r),
//       ),
//       color: AppColors.backGroundColor,
//       items: List.generate(wishListController.filterOptions.length, (optionIndex) {
//         bool isSelected = wishListController.selectedSortOption.value == optionIndex;
//
//         return PopupMenuItem<int>(
//           value: optionIndex,
//           padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 wishListController.filterOptions[optionIndex],
//                 style: TextStyle(
//                   fontSize: 15.sp,
//                   fontWeight: FontWeight.w500,
//                   color: AppColors.buttonColor,
//                 ),
//               ),
//               Icon(
//                 isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
//                 size: 20.sp,
//                 color: isSelected ? AppColors.darkOrange : Colors.grey,
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//
//     if (selected != null) {
//       wishListController.selectedWishListOption.value = selected;
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Selected: ${wishListController.filterOptions[selected]}")),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() => Row(
//       mainAxisAlignment: MainAxisAlignment.start,
//       children: List.generate(wishListController.filters.length, (index) {
//         bool isSelected = wishListController.selectedIndex.value == index;
//
//         return Padding(
//           padding: EdgeInsets.only(right: AppDimensions.paddingSmall),
//           child: GestureDetector(
//             onTapDown: (details) {
//               wishListController.selectedIndex.value = index;
//               _showPopupMenu(
//                 context,
//                 details.globalPosition,
//                 index,
//               );
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(
//                 horizontal: AppDimensions.paddingMedium,
//                 vertical: AppDimensions.paddingMedium - 4,
//               ),
//               decoration: BoxDecoration(
//                 color: AppColors.backGroundColor,
//                 borderRadius: BorderRadius.circular(40.r),
//                 border: Border.all(
//                   color: isSelected
//                       ? AppColors.darkOrange
//                       : AppColors.lightGray,
//                   width: 1,
//                 ),
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   CommonText(
//                     text: wishListController.filters[index],
//                     fontSize: AppDimensions.fontMedium,
//                     fontWeight: AppFontWeights.medium,
//                     color: isSelected
//                         ? AppColors.darkOrange
//                         : AppColors.buttonColor,
//                   ),
//                   if (index != 0) ...[
//                     Spacing.width(14),
//                     Icon(
//                       Icons.keyboard_arrow_down_outlined,
//                       size: 20.sp,
//                       color: isSelected
//                           ? AppColors.darkOrange
//                           : AppColors.buttonColor,
//                     ),
//                   ]
//                 ],
//               ),
//             ),
//           ),
//         );
//       }),
//     ));
//   }
// }
import 'package:ege_main_app/customer/models/filter_option_model.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommonWishlistFilterBar extends StatelessWidget {
  final List<String> filters;
  final List<List<String>> filterOptionsList;
  final List<bool> showArrowList;
  final int selectedIndex;
  final int selectedSortOption;
  final void Function(int index) onFilterTap;
  final void Function(int filterIndex, int optionIndex) onOptionSelected;
  final void Function()? onCategoryTap;

  const CommonWishlistFilterBar({
    super.key,
    required this.filters,
    required this.filterOptionsList,
    required this.showArrowList,
    required this.selectedIndex,
    required this.selectedSortOption,
    required this.onFilterTap,
    required this.onOptionSelected,
    this.onCategoryTap,
  });

  void _showPopupMenu(
      BuildContext context, Offset offset, int filterIndex) async {
    if (filterIndex == 2 && onCategoryTap != null) {
      // ✅ Show custom popup for "Categories"
      onCategoryTap!();
      return;
    }

    final options = filterOptionsList[filterIndex];
    final selected = await showMenu<int>(
      context: context,
      position: RelativeRect.fromLTRB(offset.dx - 60, offset.dy + 30, offset.dx, offset.dy),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      color: AppColors.backGroundColor,
      items: List<PopupMenuEntry<int>>.generate(
        options.length * 2 - 1,
            (i) {
          if (i.isOdd) {
            return PopupMenuItem<int>(
              enabled: false, // prevent clicks
              height: 0, // prevent extra padding
              child: Divider(
                height: 2,
                thickness: 1,
                color: AppColors.borderColor,
              ),
            );
          }

          final index = i ~/ 2;
          bool isSelected = selectedSortOption == index;

          return PopupMenuItem<int>(
            value: index,
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingMedium,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CommonText(
                  text: options[index],
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.medium,
                  color: AppColors.buttonColor,
                ),
                Icon(
                  isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                  size: 20.sp,
                  color: isSelected ? AppColors.buttonColor : Colors.grey,
                ),
              ],
            ),
          );
        },
      ),
      // items: List<PopupMenuEntry<int>>.generate(
      //   options.length * 2 - 1,
      //       (i) {
      //     if (i.isOdd) {
      //       return const PopupMenuDivider(height: 2, color: AppColors.borderColor);
      //     }
      //     final index = i ~/ 2;
      //     bool isSelected = selectedSortOption == index;
      //     return PopupMenuItem<int>(
      //       value: index,
      //       padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium),
      //       child: Row(
      //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //         children: [
      //           CommonText(
      //             text: options[index],
      //             fontSize: AppDimensions.fontXMedium,
      //             fontWeight: AppFontWeights.medium,
      //             color: AppColors.buttonColor,
      //           ),
      //           Icon(
      //             isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
      //             size: 20.sp,
      //             color: isSelected ? AppColors.buttonColor : Colors.grey,
      //           ),
      //         ],
      //       ),
      //     );
      //   },
      // ),
    );

    if (selected != null) {
      onOptionSelected(filterIndex, selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: List.generate(filters.length, (index) {
        final isSelected = selectedIndex == index;
        return Padding(
          padding: EdgeInsets.only(right: 8.w),
          child: GestureDetector(
            onTapDown: (details) {
              onFilterTap(index);
              if (index != 0 && filterOptionsList[index].isNotEmpty) {
                _showPopupMenu(context, details.globalPosition, index);
              }
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.backGroundColor,
                borderRadius: BorderRadius.circular(40.r),
                border: Border.all(
                  color: isSelected ? Colors.deepOrange : Colors.grey.shade300,
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    filters[index],
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: isSelected ? Colors.deepOrange : Colors.black87,
                    ),
                  ),
                  if (showArrowList[index]) ...[
                    SizedBox(width: 8.w),
                    Icon(
                      Icons.keyboard_arrow_down_outlined,
                      size: 20.sp,
                      color: isSelected ? Colors.deepOrange : Colors.black87,
                    ),
                  ]
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}

class CommonWishlistFilterBar1 extends StatelessWidget {
  final String title;
  final RxString selectedSort;
  final RxString selectedCategory;
  final RxString selectedDiscount;
  final List<String> sortOptions;
  final List<String> discountOptions;
  final List<FilterOption> categoryOptions;

  final void Function(String value) onSortChanged;
  final void Function(String value) onCategoryChanged;
  final void Function(String value) onDiscountChanged;

  const CommonWishlistFilterBar1({
    super.key,
    required this.title,
    required this.selectedSort,
    required this.selectedCategory,
    required this.selectedDiscount,
    required this.sortOptions,
    required this.discountOptions,
    required this.categoryOptions,
    required this.onSortChanged,
    required this.onCategoryChanged,
    required this.onDiscountChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CommonText(
          text: title,
          fontSize: AppDimensions.fontXLarge32,
          fontWeight: AppFontWeights.bold,
          color: AppColors.buttonColor,
        ),
        Row(
          children: [
            // Static label
            CustomPopupMenuSimple(
              label: 'All Wishlist',
              options: const [],
              selectedValue: '',
              onSelected: (_) {},
              enablePopup: false,
            ),
            Spacing.width(6),
            Obx(() => CustomPopupMenuSimple(
              label: 'Sort by',
              options: sortOptions,
              selectedValue: selectedSort.value,
              onSelected: onSortChanged,
            )),
            Spacing.width(6),
            Obx(() {
              final updatedOptions = categoryOptions.map((e) {
                return FilterOption(
                  title: e.title,
                  subtitle: e.subtitle,
                  image: e.image,
                  selected: e.title == selectedCategory.value,
                );
              }).toList();

              return CustomPopupMenuRich(
                label: 'Categories',
                options: updatedOptions,
                onSelected: onCategoryChanged,
              );
            }),
            Spacing.width(6),
            Obx(() => CustomPopupMenuSimple(
              label: 'Discount',
              options: discountOptions,
              selectedValue: selectedDiscount.value,
              onSelected: onDiscountChanged,
            )),
          ],
        ),
      ],
    );
  }
}

class CustomPopupMenuSimple extends StatelessWidget {
  final String label;
  final List<String> options;
  final String selectedValue;
  final ValueChanged<String> onSelected;
  final bool enablePopup;

  const CustomPopupMenuSimple({
    super.key,
    required this.label,
    required this.options,
    required this.selectedValue,
    required this.onSelected,
    this.enablePopup = true,
  });

  @override
  Widget build(BuildContext context) {
    final childWidget = Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CommonText(
            text: label,
            fontSize: AppDimensions.fontMedium,
            fontWeight: AppFontWeights.medium,
            color: AppColors.buttonColor,
          ),
          if (enablePopup) ...[
            Spacing.width(4),
            Icon(Icons.keyboard_arrow_down, size: 25.r),
          ],
        ],
      ),
    );

    return enablePopup
        ? PopupMenuButton<String>(
      color: AppColors.backGroundColor,
      offset: const Offset(0, 40),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      onSelected: onSelected,
      itemBuilder: (context) {
        List<PopupMenuEntry<String>> items = [];

        // for (int i = 0; i < options.length; i++) {
        //   items.add(
        //     PopupMenuItem<String>(
        //       value: options[i],
        //       child: Row(
        //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //         children: [
        //           Padding(
        //             padding: EdgeInsets.only(right: 18.0),
        //             child: CommonText(
        //               text: options[i],
        //               fontSize: AppDimensions.fontXMedium,
        //               fontWeight: AppFontWeights.medium,
        //               color: AppColors.buttonColor,
        //             ),
        //           ),
        //           Icon(
        //             selectedValue == options[i]
        //                 ? Icons.radio_button_checked
        //                 : Icons.radio_button_off,
        //             size: 20.sp,
        //             color: selectedValue == options[i]
        //                 ? AppColors.buttonColor
        //                 : Colors.grey,
        //           ),
        //         ],
        //       ),
        //     ),
        //   );
        //
        //   if (i < options.length - 1) {
        //     items.add(PopupMenuDivider(
        //         height: 2, color: AppColors.borderColor));
        //   }
        // }
        for (int i = 0; i < options.length; i++) {
          items.add(
            PopupMenuItem<String>(
              value: options[i],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: 18.0),
                    child: CommonText(
                      text: options[i],
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.medium,
                      color: AppColors.buttonColor,
                    ),
                  ),
                  Icon(
                    selectedValue == options[i]
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                    size: 20.sp,
                    color: selectedValue == options[i]
                        ? AppColors.buttonColor
                        : Colors.grey,
                  ),
                ],
              ),
            ),
          );

          if (i < options.length - 1) {
            items.add(
              PopupMenuItem<String>(
                enabled: false, // divider not selectable
                height: 0, // no extra padding
                child: Divider(
                  height: 2,
                  thickness: 1,
                  color: AppColors.borderColor,
                ),
              ),
            );
          }
        }

        return items;
      },
      child: childWidget,
    )
        : childWidget;
  }
}

class CustomPopupMenuRich extends StatelessWidget {
  final String label;
  final List<FilterOption> options;
  final ValueChanged<String> onSelected;

  const CustomPopupMenuRich({
    super.key,
    required this.label,
    required this.options,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      offset: const Offset(0, 40),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      color: AppColors.backGroundColor,
      onSelected: onSelected,
      itemBuilder: (context) => options.map((option) {
        return PopupMenuItem<String>(
          value: option.title,
          child: Padding(
            padding: EdgeInsets.only(bottom: 14.0.h),
            child: Container(
              padding: EdgeInsets.all(10.0.r),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.lightXGray, width: 2.w),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(18.r),
                    decoration: BoxDecoration(
                      color: AppColors.lightXXGray,
                      shape: BoxShape.circle,
                    ),
                    child: getSvgImage(
                      option.image,
                      color: AppColors.buttonColor,
                      height: option.title == 'Free Shipping' ? 36.h : 45.h,
                      width: option.title == 'Free Shipping' ? 36.w : 45.w,
                    ),
                  ),
                  Spacing.width(12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonText(
                          text: option.title,
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.bold,
                          color: AppColors.buttonColor,
                        ),
                        Spacing.height(4),
                        CommonText(
                          text: option.subtitle,
                          fontSize: AppDimensions.fontMedium - 2,
                          fontWeight: AppFontWeights.medium,
                          color: AppColors.blueLightGray,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 8.0.w),
                    child: Icon(
                      option.selected
                          ? Icons.check_circle
                          : Icons.circle_outlined,
                      color: option.selected
                          ? AppColors.buttonColor
                          : AppColors.blueLightGray,
                      size: 18,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CommonText(
              text: label,
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.medium,
              color: AppColors.buttonColor,
            ),
            Spacing.width(4),
            Icon(Icons.keyboard_arrow_down, size: 25.r),
          ],
        ),
      ),
    );
  }
}




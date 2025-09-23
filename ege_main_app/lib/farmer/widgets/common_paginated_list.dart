// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class CommonPaginatedList extends StatefulWidget {
//   final List<Map<String, dynamic>> items;
//   final Widget Function(Map<String, dynamic> item) itemBuilder;
//
//   const CommonPaginatedList({
//     super.key,
//     required this.items,
//     required this.itemBuilder,
//   });
//
//   @override
//   State<CommonPaginatedList> createState() => _CommonPaginatedListState();
// }
//
// class _CommonPaginatedListState extends State<CommonPaginatedList> {
//   final RxInt selectedPage = 1.obs;
//   final RxInt showResultCount = 4.obs;
//
//   List<int> _buildPageNumbers(int totalPages, int currentPage) {
//     const int maxVisible = 6;
//     List<int> pages = [];
//
//     if (totalPages <= maxVisible) {
//       pages = List.generate(totalPages, (i) => i + 1);
//     } else {
//       if (currentPage <= maxVisible - 2) {
//         pages = List.generate(maxVisible - 1, (i) => i + 1);
//         pages.add(-1);
//         pages.add(totalPages);
//       } else if (currentPage >= totalPages - (maxVisible - 3)) {
//         pages.add(1);
//         pages.add(-1);
//         for (int i = totalPages - (maxVisible - 2); i <= totalPages; i++) {
//           pages.add(i);
//         }
//       } else {
//         pages.add(1);
//         for (int i = currentPage - 1; i <= currentPage + 1; i++) {
//           pages.add(i);
//         }
//         pages.add(-1);
//         pages.add(totalPages);
//       }
//     }
//     return pages;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     int totalPages = (widget.items.length / showResultCount.value).ceil();
//     int startIndex = (selectedPage.value - 1) * showResultCount.value;
//     int endIndex = startIndex + showResultCount.value;
//     List<Map<String, dynamic>> paginatedItems = widget.items.sublist(
//       startIndex,
//       endIndex > widget.items.length ? widget.items.length : endIndex,
//     );
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (paginatedItems.isEmpty)
//           Padding(
//             padding: EdgeInsets.all(20.r),
//             child: NoDataFound(message:"No data found")
//           )
//         else ...paginatedItems.map((item) => widget.itemBuilder(item)),
//         Spacing.height(20.h),
//         Row(
//           children: [
//             InkWell(
//               onTap: selectedPage.value > 1 ? () {
//                 setState(() {
//                   selectedPage.value--;
//                 });
//               } : null,
//               child: Icon(Icons.chevron_left, color: AppColors.closeColor, size: 22.sp),
//             ),
//             Expanded(
//               child: Wrap(
//                 alignment: WrapAlignment.center,
//                 spacing: 0.w,
//                 children: _buildPageNumbers(totalPages, selectedPage.value).map((pageNum) {
//                   bool isEllipsis = pageNum == -1;
//                   bool isSelected = selectedPage.value == pageNum;
//
//                   return isEllipsis ? Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 6.w),
//                     child: CommonText(
//                       text: "...",
//                       color: AppColors.closeColor,
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: AppFontWeights.medium,
//                     ),
//                   )
//                       : GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         selectedPage.value = pageNum;
//                       });
//                     },
//                     child: Container(
//                       padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
//                       decoration: BoxDecoration(
//                         color: isSelected ? AppColors.softPinkBackground : Colors.transparent,
//                         borderRadius: BorderRadius.circular(10.r),
//                       ),
//                       child: CommonText(
//                         text: "$pageNum",
//                         color: isSelected ? AppColors.pinkMagenta : AppColors.closeColor,
//                         fontSize: AppDimensions.fontMedium,
//                         fontWeight: isSelected ? AppFontWeights.extraBold : AppFontWeights.semiBold,
//                       ),
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ),
//             InkWell(
//               onTap: selectedPage.value < totalPages ? () {
//                 setState(() {
//                   selectedPage.value++;
//                 });
//               } : null,
//               child: Icon(Icons.chevron_right, color: AppColors.closeColor, size: 22.sp),
//             ),
//           ],
//         ),
//         Spacing.height(8.h),
//         Padding(
//           padding: EdgeInsets.symmetric(horizontal: 12.w),
//           child: Row(
//             children: [
//               CommonText(
//                 text: "Show result: ",
//                 color: AppColors.slateGray,
//                 fontSize: AppDimensions.fontMedium,
//                 fontWeight: AppFontWeights.medium,
//               ),
//               const Spacer(),
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
//                 decoration: BoxDecoration(
//                   border: Border.all(
//                     color: AppColors.lightGray,
//                   ),
//                   borderRadius: BorderRadius.circular(8.r),
//                 ),
//                 child: DropdownButton<int>(
//                   value: showResultCount.value,
//                   underline: const SizedBox(),
//                   isDense: true,
//                   items: [4, 8, 12].map((value) {
//                     return DropdownMenuItem<int>(
//                       value: value,
//                       child: Text("$value"),
//                     );
//                   }).toList(),
//                   onChanged: (value) {
//                     setState(() {
//                       showResultCount.value = value!;
//                       selectedPage.value = 1;
//                     });
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//         Spacing.height(12.h),
//       ],
//     );
//   }
// }
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/model/pagination/pagination_model.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonPaginatedList extends StatefulWidget {
  final List<Map<String, dynamic>> items;
  final Widget Function(Map<String, dynamic> item) itemBuilder;
  final PaginationModel pagination;
  final Function(int page, int limit) onPageChanged;

  const CommonPaginatedList({
    super.key,
    required this.items,
    required this.itemBuilder,
    required this.pagination,
    required this.onPageChanged,
  });

  @override
  State<CommonPaginatedList> createState() => _CommonPaginatedListState();
}

class _CommonPaginatedListState extends State<CommonPaginatedList> {
  late int selectedPage;
  late int showResultCount;

  @override
  void initState() {
    super.initState();
    selectedPage = widget.pagination.currentPage;
    showResultCount = 4;
  }

  List<int> _buildPageNumbers(int totalPages, int currentPage) {
    const int maxVisible = 6;
    List<int> pages = [];

    if (totalPages <= maxVisible) {
      pages = List.generate(totalPages, (i) => i + 1);
    } else {
      if (currentPage <= maxVisible - 2) {
        pages = List.generate(maxVisible - 1, (i) => i + 1);
        pages.add(-1);
        pages.add(totalPages);
      } else if (currentPage >= totalPages - (maxVisible - 3)) {
        pages.add(1);
        pages.add(-1);
        for (int i = totalPages - (maxVisible - 2); i <= totalPages; i++) {
          pages.add(i);
        }
      } else {
        pages.add(1);
        for (int i = currentPage - 1; i <= currentPage + 1; i++) {
          pages.add(i);
        }
        pages.add(-1);
        pages.add(totalPages);
      }
    }
    return pages;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.items.isEmpty)
          Padding(
            padding: EdgeInsets.all(20.r),
            child: const NoDataFound(message: "No data found"),
          )
        else
          ...widget.items.map((item) => widget.itemBuilder(item)),

        Spacing.height(20.h),

        // Pagination row
        Row(
          children: [
            InkWell(
              onTap: widget.pagination.hasPrevPage
                  ? () {
                setState(() {
                  selectedPage--;
                });
                widget.onPageChanged(selectedPage, showResultCount);
              }
                  : null,
              child: Icon(Icons.chevron_left,
                  color: AppColors.closeColor, size: 22.sp),
            ),
            Expanded(
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 0.w,
                children: _buildPageNumbers(
                    widget.pagination.totalPages, selectedPage)
                    .map((pageNum) {
                  bool isEllipsis = pageNum == -1;
                  bool isSelected = selectedPage == pageNum;

                  return isEllipsis
                      ? Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6.w),
                    child: CommonText(
                      text: "...",
                      color: AppColors.closeColor,
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.medium,
                    ),
                  )
                      : GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedPage = pageNum;
                      });
                      widget.onPageChanged(
                          selectedPage, showResultCount);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.softPinkBackground
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: CommonText(
                        text: "$pageNum",
                        color: isSelected
                            ? AppColors.pinkMagenta
                            : AppColors.closeColor,
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: isSelected
                            ? AppFontWeights.extraBold
                            : AppFontWeights.semiBold,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            InkWell(
              onTap: widget.pagination.hasNextPage
                  ? () {
                setState(() {
                  selectedPage++;
                });
                widget.onPageChanged(selectedPage, showResultCount);
              }
                  : null,
              child: Icon(Icons.chevron_right,
                  color: AppColors.closeColor, size: 22.sp),
            ),
          ],
        ),

        Spacing.height(8.h),

        // Results per page dropdown
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Row(
            children: [
              CommonText(
                text: "Show result: ",
                color: AppColors.slateGray,
                fontSize: AppDimensions.fontMedium,
                fontWeight: AppFontWeights.medium,
              ),
              const Spacer(),
              Container(
                padding:
                EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.lightGray),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: DropdownButton<int>(
                  value: showResultCount,
                  underline: const SizedBox(),
                  isDense: true,
                  items: [4, 8, 12].map((value) {
                    return DropdownMenuItem<int>(
                      value: value,
                      child: Text("$value"),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      showResultCount = value!;
                      selectedPage = 1;
                    });
                    widget.onPageChanged(selectedPage, showResultCount);
                  },
                ),
              ),
            ],
          ),
        ),

        Spacing.height(12.h),
      ],
    );
  }
}


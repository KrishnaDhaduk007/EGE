// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
//
// import '../../utils/colors.dart';
// import '../../utils/constant.dart';
// import '../../utils/images.dart';
// import 'common_button_widget.dart';
// import 'common_text.dart';
// import 'constant_widget.dart';
//
// class CommonWebAppbar extends StatelessWidget {
//   const CommonWebAppbar(
//       {super.key,
//       this.onChanged,
//       this.controller,
//       this.focusNode,
//       this.suffixIcon,
//       this.signup,
//       this.signIn,
//       this.bagTap,
//       this.notificationTap,
//       this.padding});
//
//   final void Function(String)? onChanged;
//   final TextEditingController? controller;
//   final FocusNode? focusNode;
//   final Widget? suffixIcon;
//   final void Function()? signup;
//   final void Function()? signIn;
//   final void Function()? bagTap;
//   final void Function()? notificationTap;
//   final EdgeInsetsGeometry? padding;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingMedium - 1),
//       decoration: BoxDecoration(
//         color: AppColors.backGroundColor,
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.gray.withOpacity(0.1),
//             spreadRadius: 1.r,
//             blurRadius: 5.r,
//             offset: Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Padding(
//         padding: padding ??
//             EdgeInsets.symmetric(horizontal: AppDimensions.paddingXLarge60),
//         child: Row(
//           children: [
//             Row(
//               children: [
//                 getSvgImage(ImagePath.appLogo, height: 44.h, width: 4.w),
//                 Spacing.width(8),
//                 CommonText(
//                   text: 'EGE',
//                   fontSize: AppDimensions.fontXMedium + 2.0,
//                   fontWeight: AppFontWeights.orignalBold,
//                   color: AppColors.blackColor,
//                 )
//               ],
//             ),
//             Spacer(),
//             Expanded(
//               flex: 1,
//               child: Container(
//                 height: 70.h,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: AppColors.lightGray),
//                   borderRadius: BorderRadius.circular(55.r),
//                 ),
//                 child: TextField(
//                   onChanged: onChanged,
//                   controller: controller,
//                   focusNode: focusNode,
//                   decoration: InputDecoration(
//                     hintText: 'Search',
//                     hintStyle: TextStyle(
//                       color: AppColors.blueGrey,
//                       fontSize: AppDimensions.fontXMedium,
//                     ),
//                     prefixIcon: Icon(
//                       Icons.search_rounded,
//                       color: AppColors.lightXGray1,
//                     ),
//                     suffixIcon: suffixIcon,
//                     border: InputBorder.none,
//                     contentPadding: EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingMedium,
//                       vertical: AppDimensions.paddingSmall + 4,
//                     ),
//                   ),
//                   textInputAction: TextInputAction.search,
//                 ),
//               ),
//             ),
//             Row(
//               children: [
//                 Spacing.width(16),
//                 Stack(
//                   clipBehavior: Clip.none,
//                   children: [
//                     Container(
//                       padding: EdgeInsets.all(14.r),
//                       decoration: BoxDecoration(
//                         border: Border.all(color: AppColors.lightGray),
//                         shape: BoxShape.circle,
//                       ),
//                       child: getSvgImage(
//                         "bag.svg",
//                         color: AppColors.buttonColor,
//                       ),
//                     ),
//                     Positioned(
//                       top: -1,
//                       right: -3,
//                       child: Container(
//                         padding: EdgeInsets.symmetric(
//                           horizontal: AppDimensions.paddingSmall - 2,
//                           vertical: 2.h,
//                         ),
//                         decoration: BoxDecoration(
//                           color: AppColors.alertRed,
//                           shape: BoxShape.circle,
//                         ),
//                         constraints: BoxConstraints(
//                           minWidth: 18.w,
//                           minHeight: 18.h,
//                         ),
//                         child: Center(
//                             child: CommonText(
//                           text: '5',
//                           fontSize: AppDimensions.fontSmall,
//                           fontWeight: AppFontWeights.extraBold,
//                           color: AppColors.backGroundColor,
//                         )),
//                       ),
//                     ),
//                   ],
//                 ),
//                 Spacing.width(16),
//                 Stack(
//                   clipBehavior: Clip.none,
//                   children: [
//                     GestureDetector(
//                       onTap: notificationTap,
//                       child: Container(
//                         padding: EdgeInsets.all(14.r),
//                         decoration: BoxDecoration(
//                           border: Border.all(color: AppColors.lightGray),
//                           shape: BoxShape.circle,
//                         ),
//                         child: getSvgImage(
//                           "notification.svg",
//                           color: AppColors.buttonColor,
//                         ),
//                       ),
//                     ),
//                     Positioned(
//                       top: -1,
//                       right: -3,
//                       child: Container(
//                         padding: EdgeInsets.symmetric(horizontal:AppDimensions.paddingSmall - 2, vertical: 2.h),
//                         decoration: BoxDecoration(
//                           color:  AppColors.alertRed,
//                           shape: BoxShape.circle,
//                         ),
//                         constraints: BoxConstraints(minWidth: 18.w, minHeight: 18.h),
//                         child:Center(
//                             child: CommonText(
//                               text: '3',
//                               fontSize: AppDimensions.fontSmall,
//                               fontWeight: AppFontWeights.extraBold,
//                               color: AppColors.backGroundColor,
//                             ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 Spacing.width(16),
//                 CommonButton(
//                   text: 'Sign Up',
//                   backgroundColor: Colors.transparent,
//                   textColor: AppColors.buttonColor,
//                   onPressed: () {},
//                 ),
//                 Spacing.width(16),
//                 CommonButton(
//                   text: 'Sign In',
//                   backgroundColor: AppColors.buttonColor,
//                   textColor: AppColors.backGroundColor,
//                   onPressed: () {},
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../web/widgets/c_web_appbar_search_widget.dart';

class CommonWebAppbar extends StatefulWidget {
  const CommonWebAppbar({
    super.key,
    this.onChanged,
    this.controller,
    this.focusNode,
    this.suffixIcon,
    this.bagTap,
    this.notificationTap,
    this.padding,
    this.searchItems,
    this.onSearchItemSelected,
  });

  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final Widget? suffixIcon;
  final void Function()? bagTap;
  final void Function()? notificationTap;
  final EdgeInsetsGeometry? padding;
  final List<SearchResult>? searchItems;
  final void Function(SearchResult)? onSearchItemSelected;

  @override
  State<CommonWebAppbar> createState() => _CommonWebAppbarState();
}

class _CommonWebAppbarState extends State<CommonWebAppbar> {
  bool _showDropdown = false;
  late TextEditingController _searchController;
  late FocusNode _searchFocusNode;
  OverlayEntry? _overlayEntry;
  final GlobalKey _searchFieldKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _searchController = widget.controller ?? TextEditingController();
    _searchFocusNode = widget.focusNode ?? FocusNode();
    _searchFocusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _searchFocusNode.removeListener(_onFocusChanged);
    if (widget.controller == null) _searchController.dispose();
    if (widget.focusNode == null) _searchFocusNode.dispose();
    _removeOverlay();
    super.dispose();
  }

  void _onFocusChanged() {
    if (_searchFocusNode.hasFocus) {
      _showSearchDropdown();
    } else {
      Future.delayed(Duration(milliseconds: 200), () {
        _hideSearchDropdown();
      });
    }
  }

  // void _onSearchChanged(String value) {
  //   widget.onChanged?.call(value);
  //   if (!_showDropdown) {
  //     _showSearchDropdown();
  //   } else {
  //     _updateOverlay();
  //   }
  // }

  void _showSearchDropdown() {
    if (_showDropdown) return;
    setState(() => _showDropdown = true);
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _hideSearchDropdown() {
    if (!_showDropdown) return;
    setState(() => _showDropdown = false);
    _removeOverlay();
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  // void _updateOverlay() {
  //   _overlayEntry?.markNeedsBuild();
  // }

  OverlayEntry _createOverlayEntry() {
    final RenderBox renderBox = _searchFieldKey.currentContext!.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);
    final items = widget.searchItems ?? [];

    return OverlayEntry(
      builder: (context) => Positioned(
        left: offset.dx,
        top: offset.dy + size.height + 5,
        width: size.width,
        child: Material(
          elevation: 8,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            constraints: const BoxConstraints(maxHeight: 300),
            decoration: BoxDecoration(
              color: AppColors.backGroundColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.lightGray),
            ),
            child: items.isEmpty
                ? Padding(
              padding: EdgeInsets.all(AppDimensions.paddingMedium),
              child: CommonText(
                text: 'No results found',
                color: AppColors.blueGrey,
                fontSize: AppDimensions.fontMedium,
              ),
            )
                : ListView.builder(
              shrinkWrap: true,
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return InkWell(
                  onTap: () {
                    _searchController.text = item.title;
                    widget.onSearchItemSelected?.call(item);
                    _hideSearchDropdown();
                    _searchFocusNode.unfocus();
                  },
                  // child: ListTile(
                  //   leading: ClipRRect(
                  //     borderRadius: BorderRadius.circular(8.r),
                  //     child: Image.network(
                  //       item.imageUrl,
                  //       width: 60.w,
                  //       height: 60.h,
                  //       fit: BoxFit.cover,
                  //       errorBuilder: (context, error, stackTrace) {
                  //         return Container(
                  //           width: 60.w,
                  //           height: 60.h,
                  //           color: Colors.grey[300],
                  //           child: Icon(
                  //             Icons.image_not_supported,
                  //             color: Colors.grey[600],
                  //           ),
                  //         );
                  //       },
                  //     ),
                  //   ),
                  child: ListTile(
                    leading: Image.network(
                      item.imageUrl,
                      width: 60.w,
                      height: 60.h,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 60.w,
                          height: 60.h,
                          color: AppColors.blueGrey,
                          child: Icon(
                            Icons.image_not_supported,
                            color: AppColors.blueLightGray,
                          ),
                        );
                      },
                    ),
                    // contentPadding: EdgeInsets.all(12.r),
                    title: CommonText(
                      text: item.title,
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.medium,
                      color: AppColors.buttonColor,

                    ),
                    subtitle: CommonText(
                      text: item.price,
                      fontSize: AppDimensions.fontMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.buttonColor,
                    ),
                    trailing: Icon(
                      Icons.favorite_border,
                      color: AppColors.blueGrey,
                      size: 30.r,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingMedium - 1),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        boxShadow: [
          BoxShadow(
            color: AppColors.gray.withOpacity(0.1),
            spreadRadius: 1.r,
            blurRadius: 5.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: widget.padding ?? EdgeInsets.symmetric(horizontal: AppDimensions.paddingXLarge60),
        child: Row(
          children: [
            _buildLogoSection(),
            const Spacer(),
            _buildSearchField(),
            Spacing.width(16),
            _buildIconWithBadge(iconPath: "bag.svg", badgeCount: 5, onTap: widget.bagTap),
            Spacing.width(16),
            _buildIconWithBadge(iconPath: "notification.svg", badgeCount: 3, onTap: widget.notificationTap),
            Spacing.width(16),
            CommonButton(text: 'Sign Up', backgroundColor: Colors.transparent, textColor: AppColors.buttonColor, onPressed: () {}),
            Spacing.width(16),
            CommonButton(text: 'Sign In', backgroundColor: AppColors.buttonColor, textColor: AppColors.backGroundColor, onPressed: () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoSection() {
    return Row(
      children: [
        getSvgImage(ImagePath.appLogoPinkMagentaSvg, height: 44.h, width: 4.w),
        Spacing.width(8),
        CommonText(
          text: 'EGE',
          fontSize: AppDimensions.fontLarge + 2.0,
          fontWeight: AppFontWeights.bold,
          color: AppColors.buttonColor,
        ),
      ],
    );
  }

  Widget _buildSearchField() {
    return Expanded(
      flex: 1,
      child: CommonWebAppBarSearchWidget(
        controller: widget.controller,
        focusNode: widget.focusNode,
        onChanged: widget.onChanged,
        suffixIcon: widget.suffixIcon,
        searchItems: widget.searchItems,
        onSearchItemSelected: widget.onSearchItemSelected,
      ),
    );
  }


  // Widget _buildSearchField() {
  //   return Expanded(
  //     flex: 1,
  //     child: Container(
  //       key: _searchFieldKey,
  //       height: 70.h,
  //       decoration: BoxDecoration(
  //         border: Border.all(
  //           color: _showDropdown ? AppColors.buttonColor : AppColors.lightGray,
  //         ),
  //         borderRadius: BorderRadius.circular(55.r),
  //       ),
  //       child: TextField(
  //         onChanged: _onSearchChanged,
  //         controller: _searchController,
  //         focusNode: _searchFocusNode,
  //         textInputAction: TextInputAction.search,
  //         decoration: InputDecoration(
  //           hintText: 'Search',
  //           hintStyle: TextStyle(
  //             color: AppColors.blueGrey,
  //             fontSize: AppDimensions.fontXMedium,
  //           ),
  //           prefixIcon: Icon(Icons.search_rounded, color: AppColors.lightXGray1),
  //           suffixIcon: _showDropdown
  //               ? GestureDetector(
  //             onTap: _hideSearchDropdown,
  //             child: Icon(Icons.keyboard_arrow_up, color: AppColors.buttonColor),
  //           )
  //               : widget.suffixIcon,
  //           border: InputBorder.none,
  //           contentPadding: EdgeInsets.symmetric(
  //             horizontal: AppDimensions.paddingMedium,
  //             vertical: AppDimensions.paddingSmall + 4,
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildIconWithBadge({
    required String iconPath,
    required int badgeCount,
    void Function()? onTap,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.all(14.r),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.lightGray),
              shape: BoxShape.circle,
            ),
            child: getSvgImage(iconPath, color: AppColors.buttonColor),
          ),
        ),
        if (badgeCount > 0)
          Positioned(
            top: -1,
            right: -3,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingSmall - 2,
                vertical: 2.h,
              ),
              decoration: BoxDecoration(
                color: AppColors.alertRed,
                shape: BoxShape.circle,
              ),
              constraints: BoxConstraints(minWidth: 18.w, minHeight: 18.h),
              child: Center(
                child: CommonText(
                  text: '$badgeCount',
                  fontSize: AppDimensions.fontSmall,
                  fontWeight: AppFontWeights.extraBold,
                  color: AppColors.backGroundColor,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
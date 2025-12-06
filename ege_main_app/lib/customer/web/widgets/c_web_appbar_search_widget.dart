import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// class CommonWebAppBarSearchWidget extends StatefulWidget {
//   const CommonWebAppBarSearchWidget({
//     super.key,
//     this.onChanged,
//     this.controller,
//     this.focusNode,
//     this.suffixIcon,
//     this.searchItems,
//     this.onSearchItemSelected,
//   });
//
//   final void Function(String)? onChanged;
//   final TextEditingController? controller;
//   final FocusNode? focusNode;
//   final Widget? suffixIcon;
//   final List<SearchResult>? searchItems;
//   final void Function(SearchResult)? onSearchItemSelected;
//
//   @override
//   State<CommonWebAppBarSearchWidget> createState() => _CommonWebAppBarSearchWidgetState();
// }
//
// class _CommonWebAppBarSearchWidgetState extends State<CommonWebAppBarSearchWidget> {
//   bool _showDropdown = false;
//   late TextEditingController _searchController;
//   late FocusNode _searchFocusNode;
//   OverlayEntry? _overlayEntry;
//   final GlobalKey _searchFieldKey = GlobalKey();
//
//   @override
//   void initState() {
//     super.initState();
//     _searchController = widget.controller ?? TextEditingController();
//     _searchFocusNode = widget.focusNode ?? FocusNode();
//     _searchFocusNode.addListener(_onFocusChanged);
//   }
//
//   @override
//   void dispose() {
//     _searchFocusNode.removeListener(_onFocusChanged);
//     if (widget.controller == null) _searchController.dispose();
//     if (widget.focusNode == null) _searchFocusNode.dispose();
//     _removeOverlay();
//     super.dispose();
//   }
//
//   void _onFocusChanged() {
//     if (_searchFocusNode.hasFocus && !_showDropdown) {
//       _showSearchDropdown();
//     }
//   }
//
//   void _onSearchChanged(String value) {
//     widget.onChanged?.call(value);
//     if (!_showDropdown) {
//       _showSearchDropdown();
//     } else {
//       _updateOverlay();
//     }
//   }
//
//   void _showSearchDropdown() {
//     if (_showDropdown) return;
//     setState(() => _showDropdown = true);
//     _overlayEntry = _createOverlayEntry();
//     Overlay.of(context).insert(_overlayEntry!);
//   }
//
//   void _hideSearchDropdown() {
//     if (!_showDropdown) return;
//     setState(() => _showDropdown = false);
//     _removeOverlay();
//   }
//
//   void _removeOverlay() {
//     _overlayEntry?.remove();
//     _overlayEntry = null;
//   }
//
//   void _updateOverlay() {
//     _overlayEntry?.markNeedsBuild();
//   }
//
//   OverlayEntry _createOverlayEntry() {
//     final RenderBox renderBox =
//         _searchFieldKey.currentContext!.findRenderObject() as RenderBox;
//     final size = renderBox.size;
//     final offset = renderBox.localToGlobal(Offset.zero);
//     final items = widget.searchItems ?? [];
//
//     return OverlayEntry(
//       builder: (context) => Positioned(
//         left: offset.dx,
//         top: offset.dy + size.height + 5,
//         width: size.width,
//         child: Material(
//           elevation: 8,
//           borderRadius: BorderRadius.circular(12),
//           child: Container(
//             constraints: const BoxConstraints(maxHeight: 300),
//             decoration: BoxDecoration(
//               color: AppColors.backGroundColor,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: AppColors.lightGray),
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Padding(
//                   padding: EdgeInsets.only(
//                       top: AppDimensions.paddingMedium,
//                       right: AppDimensions.paddingMedium,
//                       left: AppDimensions.paddingMedium),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       CommonText(
//                         text: "Recent",
//                         color: AppColors.buttonColor,
//                         fontSize: AppDimensions.fontXMedium,
//                         fontWeight: AppFontWeights.bold,
//                       ),
//                       GestureDetector(
//                         onTap: _hideSearchDropdown,
//                         child: CommonText(
//                           text: "Clear search",
//                           color: AppColors.blueLightGray,
//                           fontSize: AppDimensions.fontMedium,
//                           fontWeight: AppFontWeights.semiBold,
//                           decoration: TextDecoration.underline,
//                           decorationColor: AppColors.blueLightGray,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 if (items.isEmpty)
//                   Padding(
//                     padding: EdgeInsets.all(AppDimensions.paddingMedium),
//                     child: CommonText(
//                       text: 'No results found',
//                       color: AppColors.blueGrey,
//                       fontSize: AppDimensions.fontMedium,
//                     ),
//                   )
//                 else Flexible(
//                     child: ListView.builder(
//                       shrinkWrap: true,
//                       itemCount: items.length,
//                       itemBuilder: (context, index) {
//                         final item = items[index];
//                         return ListTile(
//                           leading: GestureDetector(
//                             onTap: () {
//                               _searchController.text = item.title;
//                               widget.onSearchItemSelected?.call(item);
//                             },
//                             child: Image.network(
//                               item.imageUrl,
//                               width: 60.w,
//                               height: 60.h,
//                               fit: BoxFit.cover,
//                               errorBuilder: (context, error, stackTrace) {
//                                 return Container(
//                                   width: 60.w,
//                                   height: 60.h,
//                                   color: AppColors.blueGrey,
//                                   child: Icon(
//                                     Icons.image_not_supported,
//                                     color: AppColors.blueLightGray,
//                                   ),
//                                 );
//                               },
//                             ),
//                           ),
//                           title: GestureDetector(
//                             onTap: () {
//                               _searchController.text = item.title;
//                               widget.onSearchItemSelected?.call(item);
//                             },
//                             child: CommonText(
//                               text: item.title,
//                               fontSize: AppDimensions.fontMedium,
//                               fontWeight: AppFontWeights.medium,
//                               color: AppColors.buttonColor,
//                             ),
//                           ),
//                           subtitle: CommonText(
//                             text: item.price,
//                             fontSize: AppDimensions.fontMedium,
//                             fontWeight: AppFontWeights.bold,
//                             color: AppColors.buttonColor,
//                           ),
//                           trailing: GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 item.isFavorite = !item.isFavorite;
//                               });
//                             },
//                             child: Icon(
//                               item.isFavorite
//                                   ? Icons.favorite
//                                   : Icons.favorite_border,
//                               color: item.isFavorite
//                                   ? AppColors.buttonColor
//                                   : AppColors.blueGrey,
//                               size: 30.r,
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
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
//           // suffixIcon: _showDropdown
//           //     ? GestureDetector(
//           //         onTap: _hideSearchDropdown,
//           //         child: Icon(Icons.keyboard_arrow_up, color: AppColors.buttonColor),
//           //       )
//           //     : widget.suffixIcon,
//           border: InputBorder.none,
//           contentPadding: EdgeInsets.symmetric(
//             horizontal: AppDimensions.paddingMedium,
//             vertical: AppDimensions.paddingSmall + 4,
//           ),
//         ),
//       ),
//     );
//   }
// }
class CommonWebAppBarSearchWidget extends StatefulWidget {
  const CommonWebAppBarSearchWidget({
    super.key,
    this.onChanged,
    this.controller,
    this.focusNode,
    this.suffixIcon,
    this.searchItems,
    this.onSearchItemSelected,
  });

  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final Widget? suffixIcon;
  final List<SearchResult>? searchItems;
  final void Function(SearchResult)? onSearchItemSelected;

  @override
  State<CommonWebAppBarSearchWidget> createState() => _CommonWebAppBarSearchWidgetState();
}

class _CommonWebAppBarSearchWidgetState extends State<CommonWebAppBarSearchWidget> {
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
    if (_searchFocusNode.hasFocus && !_showDropdown) {
      _showSearchDropdown();
    }
  }

  void _onSearchChanged(String value) {
    widget.onChanged?.call(value);
    if (!_showDropdown) {
      _showSearchDropdown();
    } else {
      _updateOverlay();
    }
  }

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

  void _updateOverlay() {
    _overlayEntry?.markNeedsBuild();
  }

  OverlayEntry _createOverlayEntry() {
    final RenderBox renderBox = _searchFieldKey.currentContext!.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);
    final items = widget.searchItems ?? [];

    double maxHeight = MediaQuery.of(context).size.height * 0.4;

    return OverlayEntry(
      builder: (context) => Positioned(
        left: offset.dx,
        top: offset.dy + size.height + 5,
        width: size.width,
        child: Material(
          elevation: 8,
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            constraints: BoxConstraints(maxHeight: maxHeight),
            decoration: BoxDecoration(
              color: AppColors.backGroundColor,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.lightGray),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingMedium,
                    vertical: AppDimensions.paddingSmall,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommonText(
                        text: "Recent",
                        color: AppColors.buttonColor,
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.bold,
                      ),
                      GestureDetector(
                        onTap: _hideSearchDropdown,
                        child: CommonText(
                          text: "Clear search",
                          color: AppColors.blueLightGray,
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: AppFontWeights.semiBold,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.blueLightGray,
                        ),
                      ),
                    ],
                  ),
                ),
                if (items.isEmpty)
                  Padding(
                    padding: EdgeInsets.all(AppDimensions.paddingMedium),
                    child: CommonText(
                      text: 'No results found',
                      color: AppColors.blueGrey,
                      fontSize: AppDimensions.fontMedium,
                    ),
                  )
                else
                  Flexible(
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: Image.network(
                              item.imageUrl,
                              width: 60.w,
                              height: 60.h,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 60.w,
                                  height: 60.h,
                                  color: AppColors.blueGrey,
                                  child: Icon(Icons.image_not_supported, color: AppColors.blueLightGray),
                                );
                              },
                            ),
                          ),
                          title: GestureDetector(
                            onTap: () {
                              _searchController.text = item.title;
                              widget.onSearchItemSelected?.call(item);
                              _hideSearchDropdown();
                            },
                            child: CommonText(
                              text: item.title,
                              fontSize: AppDimensions.fontMedium,
                              fontWeight: AppFontWeights.medium,
                              color: AppColors.buttonColor,
                            ),
                          ),
                          subtitle: CommonText(
                            text: item.price,
                            fontSize: AppDimensions.fontSmall,
                            fontWeight: AppFontWeights.semiBold,
                            color: AppColors.blueGrey,
                          ),
                          trailing: IconButton(
                            icon: Icon(
                              item.isFavorite ? Icons.favorite : Icons.favorite_border,
                              color: item.isFavorite ? AppColors.buttonColor : AppColors.blueGrey,
                              size: 28.r,
                            ),
                            onPressed: () {
                              setState(() {
                                item.isFavorite = !item.isFavorite;
                              });
                            },
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      key: _searchFieldKey,
      height: 60.h,
      decoration: BoxDecoration(
        border: Border.all(
          color: _showDropdown ? AppColors.buttonColor : AppColors.lightGray,
        ),
        borderRadius: BorderRadius.circular(55.r),
      ),
      child: TextField(
        onChanged: _onSearchChanged,
        controller: _searchController,
        focusNode: _searchFocusNode,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: AppTexts.search,
          hintStyle: TextStyle(
            color: AppColors.blueGrey,
            fontSize: AppDimensions.fontMedium,
          ),
          prefixIcon: Icon(Icons.search, color: AppColors.lightXGray1),
          // suffixIcon: _showDropdown
          //     ? IconButton(
          //   icon: Icon(Icons.keyboard_arrow_up, color: AppColors.buttonColor),
          //   onPressed: _hideSearchDropdown,
          // )
          //     : widget.suffixIcon,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingMedium,
            vertical: AppDimensions.paddingSmall,
          ),
        ),
      ),
    );
  }
}

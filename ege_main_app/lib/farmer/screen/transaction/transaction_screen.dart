// import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// /// add new N
// class TransactionScreen extends StatefulWidget {
//   TransactionScreen({super.key});
//
//   @override
//   State<TransactionScreen> createState() => _TransactionScreenState();
// }
//
// class _TransactionScreenState extends State<TransactionScreen> {
//   final ProfileController controller = Get.put(ProfileController());
//
//   // Tabs for filter
//   final List<String> values = ['All Transactions', 'Paid', 'Unpaid'];
//   int selectedIndex = 0; // 0: All, 1: Paid, 2: Unpaid
//
//   bool _isPaid(Map<String, dynamic> order) {
//     // Prefer explicit paymentStatus if present
//     final ps = (order['paymentStatus'] ?? '').toString().toLowerCase();
//     if (ps.isNotEmpty) {
//       return ps == 'succeeded' || ps == 'success' || ps == 'paid';
//     }
//     // Fallback to generic status mapping
//     final status = (order['status'] ?? '').toString().toLowerCase();
//     return status == 'completed' || status == 'success' || status == 'paid';
//   }
//
//   bool _showInCurrentFilter(Map<String, dynamic> order) {
//     if (selectedIndex == 0) return true; // All Transactions
//     final isPaid = _isPaid(order);
//     if (selectedIndex == 1) return isPaid; // Paid
//     // Unpaid: consider pending/failed/canceled/refunded/not completed
//     if (selectedIndex == 2) {
//       if (order.containsKey('paymentStatus')) {
//         final ps = (order['paymentStatus'] ?? '').toString().toLowerCase();
//         return ps == 'pending' || ps == 'failed' || ps == 'canceled' || ps == 'cancelled';
//       }
//       final st = (order['status'] ?? '').toString().toLowerCase();
//       return st == 'pending' || st == 'failed' || st == 'canceled' || st == 'cancelled' || st == 'refunded' || st.isEmpty || !_isPaid(order);
//     }
//     return true;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.buttonColor,
//       appBar: CommonAppBar(
//         forceMaterialTransparency: true,
//         iconColor: AppColors.backGroundColor,
//         textColor: AppColors.backGroundColor,
//         title: "Transaction",
//         leading: InkWell(
//           onTap: () {
//             Get.back();
//           },
//           child: const Icon(
//             Icons.arrow_back,
//             color: AppColors.backGroundColor,
//           ),
//         ),
//         actions: [
//           IconButton(
//             icon: getSvgImage(
//               "question-circle-outlined.svg",
//               color: AppColors.backGroundColor,
//             ),
//             onPressed: () {},
//           ),
//           IconButton(
//             icon: getSvgImage(
//               "setting.svg",
//               color: AppColors.backGroundColor,
//             ),
//             onPressed: () {},
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Column(
//             children: [
//               Spacing.height(40),
//               CommonText(
//                 text: 'Total Spend',
//                 color: AppColors.blueLightGray,
//                 fontSize: AppDimensions.fontSmall,
//                 fontWeight: FontWeight.w500,
//               ),
//               Spacing.height(8),
//               CommonText(
//                 text: '\$1,245.00',
//                 color: AppColors.backGroundColor,
//                 fontSize: AppDimensions.fontLarge + 20,
//                 fontWeight: FontWeight.w700,
//               ),
//               Spacing.height(32),
//             ],
//           ),
//           Expanded(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: AppColors.backGroundColor,
//               ),
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Spacing.height(24),
//                     CommonText(
//                       text: 'Transactions',
//                       color: AppColors.buttonColor,
//                       fontSize: AppDimensions.fontXMedium,
//                       fontWeight: FontWeight.w700,
//                     ),
//                     Spacing.height(16),
//                     // Filter tabs: All Transactions | Paid | Unpaid
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: List.generate(values.length, (index) {
//                         final isSelected = index == selectedIndex;
//                         return Expanded(
//                           child: GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 selectedIndex = index;
//                               });
//                             },
//                             child: Container(
//                               margin: EdgeInsets.symmetric(horizontal: 6.w),
//                               padding: EdgeInsets.symmetric(vertical: 10.h),
//                               decoration: BoxDecoration(
//                                 color: isSelected ? AppColors.buttonColor : AppColors.lightXXGray,
//                                 borderRadius: BorderRadius.circular(8.r),
//                               ),
//                               child: Center(
//                                 child: CommonText(
//                                   text: values[index],
//                                   color: isSelected ? AppColors.backGroundColor : AppColors.buttonColor,
//                                   fontSize: AppDimensions.fontSmall,
//                                   fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         );
//                       }),
//                     ),
//                     Spacing.height(16),
//                     Expanded(
//                       child: ListView.builder(
//                         itemCount: controller.transactions.length,
//                         itemBuilder: (context, index) {
//                           final section = controller.transactions[index];
//                           // Filter orders in this section per selected tab
//                           final List<dynamic> filteredOrders = (section['orders'] as List<dynamic>)
//                               .whereType<Map<String, dynamic>>()
//                               .where(_showInCurrentFilter)
//                               .toList();
//
//                           if (filteredOrders.isEmpty) {
//                             return const SizedBox.shrink();
//                           }
//
//                           return Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               CommonText(
//                                 text: section['date'],
//                                 color: AppColors.blueLightGray,
//                                 fontSize: AppDimensions.fontSmall,
//                                 fontWeight: FontWeight.w700,
//                               ),
//                               Spacing.height(25),
//                               ListView.separated(
//                                 itemCount: filteredOrders.length,
//                                 physics: NeverScrollableScrollPhysics(),
//                                 shrinkWrap: true,
//                                 separatorBuilder: (_, __) => SizedBox.shrink(),
//                                 itemBuilder: (context, idx) {
//                                   final order = filteredOrders[idx];
//                                   return Padding(
//                                     padding: AppDimensions.paddingBottomLarge,
//                                     child: Row(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Container(
//                                           padding: EdgeInsets.all(16.r),
//                                           decoration: BoxDecoration(color: AppColors.lightXXGray, shape: BoxShape.circle),
//                                           child: getSvgImage(_isPaid(order) ? "arrow-bar-up.svg" : "arrow-bar-down.svg"),
//                                         ),
//                                         Spacing.width(16),
//                                         Expanded(
//                                           child: Column(
//                                             crossAxisAlignment: CrossAxisAlignment.start,
//                                             children: [
//                                               CommonText(
//                                                 text: "Order ${order['id']}",
//                                                 color: AppColors.buttonColor,
//                                                 fontSize: AppDimensions.fontMedium,
//                                                 fontWeight: FontWeight.w700,
//                                               ),
//                                               Spacing.height(6),
//                                               CommonText(
//                                                 text: order['method'],
//                                                 color: AppColors.blueLightGray,
//                                                 fontSize: AppDimensions.fontSmall,
//                                                 fontWeight: FontWeight.w500,
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         Column(
//                                           crossAxisAlignment: CrossAxisAlignment.end,
//                                           children: [
//                                             CommonText(
//                                               text: order['amount'],
//                                               color: AppColors.buttonColor,
//                                               fontSize: AppDimensions.fontMedium,
//                                               fontWeight: FontWeight.w700,
//                                             ),
//                                             Spacing.height(6),
//                                             CommonText(
//                                               text: (order['paymentStatus'] ?? order['status'] ?? '').toString(),
//                                               color: _isPaid(order) ? AppColors.successGreen : AppColors.errorOrangeRed,
//                                               fontSize: AppDimensions.fontSmall,
//                                               fontWeight: FontWeight.w500,
//                                             ),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   );
//                                 },
//                               ),
//                             ],
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/farmer/controller/products/f_products_controller.dart';
import 'package:ege_main_app/farmer/screen/notifications/f_notifications_screen.dart';
import 'package:ege_main_app/farmer/screen/product_details/product_details_screen.dart';
import 'package:ege_main_app/farmer/screen/product_details/product_order_details_dialog.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/farmer/widgets/f_order_overview_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> with SingleTickerProviderStateMixin {
  final FProductsController fProductsController = Get.put(FProductsController());

  int selectedIndex = 0;
  List<String> values = ['All Transactions', 'Paid', 'Unpaid'];
  List<GlobalKey> keys = [];
  List<double> widths = [];
  final TextEditingController searchController = TextEditingController();
  String selectedTimeFilter = 'All Time';
  int selectedPage = 2;
  int showResultCount = 4;
  @override
  void initState() {
    super.initState();
    keys = List.generate(values.length, (_) => GlobalKey());
    widths = List.filled(values.length, 0.0);

    WidgetsBinding.instance.addPostFrameCallback((_) => _measureWidths());
    fProductsController.getAdminOrders();

  }

  void _measureWidths() {
    bool needsUpdate = false;
    for (int i = 0; i < keys.length; i++) {
      final context = keys[i].currentContext;
      if (context != null) {
        final RenderBox box = context.findRenderObject() as RenderBox;
        final w = box.size.width;
        if (w != widths[i]) {
          widths[i] = w;
          needsUpdate = true;
        }
      }
    }
    if (needsUpdate) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray,
      appBar: FCommonAppBar(
        shadowColor: AppColors.borderColor,
        backgroundColor: AppColors.pinkMagenta,
        leading: IconButton(
          icon: Icon(Icons.menu, color: AppColors.backGroundColor),
          onPressed: Get.back,
        ),
        title: '',
      ),
      drawer: CommonDrawer(),
      body: BackgroundContainer(
        child: Padding(
          padding: AppDimensions.paddingAllXMedium,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: 'Transactions',
                  // text: 'Products',
                  fontSize: AppDimensions.fontLarge,
                  fontWeight: AppFontWeights.bold,
                  color: AppColors.backGroundColor,
                ),
                Spacing.height(20),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.backGroundColor,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Spacing.height(20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: List.generate(values.length, (index) {
                          bool isSelected = index == selectedIndex;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  key: keys[index],
                                  child: CommonText(
                                    text: values[index],
                                    color: isSelected ? AppColors.pinkMagenta : AppColors.buttonColor,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Container(
                                  height: 2,
                                  width: widths[index] > 0 ? widths[index] : null, // set measured width
                                  color: isSelected ? AppColors.pinkMagenta : Colors.transparent,
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                      Container(
                        height: 1,
                        width: double.infinity, // set measured width
                        color: AppColors.borderColor,
                      ),
                      Spacing.height(16),
                      Column(
                        children: [
                          Padding(
                            padding: AppDimensions.paddingAllMedium,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    getSvgImage(ImagePath.shoppingImage, color: AppColors.closeColor),
                                    Spacing.width(8),
                                    CommonText(
                                      text: 'Orders Overview',
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ],
                                ),
                                Spacing.height(16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: FCustomTextField(
                                        controller: searchController,
                                        hintText: 'Search...',
                                        fillColor: AppColors.gray,
                                        prefixIcon: Icons.search_sharp,
                                        fillColorCheck: true,
                                        focusedPrefixIconColor: AppColors.buttonColor,
                                        focusedBorderColor: Colors.transparent,
                                        keyboardType: TextInputType.name,
                                        onChanged:fProductsController.onAdminOrderSearchChanged,
                                      ),
                                    ),
                                    Spacing.width(10),
                                    Container(
                                      height: 56.h,
                                      width: 56.w,
                                      decoration: BoxDecoration(
                                        color: AppColors.gray,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(17.0),
                                        child: getSvgImage(ImagePath.filterImage, color: AppColors.closeColor),
                                      ),
                                    )
                                  ],
                                ),
                                Spacing.height(16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                                        decoration: BoxDecoration(
                                          color: AppColors.gray,
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.calendar_month,
                                              color: AppColors.slateGray,
                                              size: 16,
                                            ),
                                            Spacing.width(4),
                                            CommonText(
                                              text: "April 11 - April 24",
                                              fontSize: 12,
                                              fontWeight: AppFontWeights.medium,
                                              color: AppColors.slateGray,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    Spacing.width(16),
                                    Expanded(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                        decoration: BoxDecoration(
                                          color: AppColors.gray,
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.save_alt,
                                              color: AppColors.slateGray,
                                              size: 18,
                                            ),
                                            Spacing.width(4),
                                            CommonText(
                                              text: "Download",
                                              fontSize: AppDimensions.fontMedium,
                                              fontWeight: AppFontWeights.medium,
                                              color: AppColors.slateGray,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Divider(color: AppColors.lightGray),
                          Padding(
                            padding: AppDimensions.paddingAllMedium,
                            child: Row(
                              children: [
                                Container(
                                  height: 20.h,
                                  width: 20.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Color(0xffCBD5E0),
                                    ),
                                  ),
                                ),
                                Spacing.width(16),
                                CommonText(
                                  text: 'Orders',
                                  color: AppColors.slateGray,
                                  fontSize: AppDimensions.fontXMedium,
                                  fontWeight: AppFontWeights.medium,
                                ),
                              ],
                            ),
                          ),
                          _observerOrders(context),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _observerOrders(BuildContext context) {
    return Obx(() {
      if (fProductsController.adminOrdersLoading.value) {
        return CommonLoader();
      }

      if (fProductsController.filteredAdminOrdersList.isEmpty) {
        return NoDataFound(message: "No orders found");
      }

      final mappedOrders = fProductsController.filteredAdminOrdersList.map((order) {
        final firstProduct = order.products.isNotEmpty ? order.products.first.product : null;
        final orderProduct = order.products.isNotEmpty ? order.products.first : null;

        return {
          "name": firstProduct?.name ?? "Unknown",
          "id": "#${order.id}",
          "price": "₹${orderProduct?.price.toStringAsFixed(2) ?? "0.00"}/kg",
          "stock": "${orderProduct?.quantity ?? 0} kg",
          "billing": "₹${order.totalAmount.toStringAsFixed(2)}",
          "date": Constant().formatDate("${order.createdAt}"),
          "payment": order.paymentStatus,
          "status": order.status,
        };
      }).toList();

      final firstOrder = fProductsController.filteredAdminOrdersList.isNotEmpty
          ? fProductsController.filteredAdminOrdersList.first
          : null;
      final firstProduct = (firstOrder?.products.isNotEmpty ?? false)
          ? firstOrder!.products.first.product
          : null;

      return OrdersOverview(
        orders: mappedOrders,
        pagination: fProductsController.pagination.value,
        onPageChanged: (page, limit) {
          fProductsController.getAdminOrders(page: page, limit: limit);
        },
        viewBarcodeOnTap: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              final createdAtString = firstProduct?.createdAt.toIso8601String() ?? DateTime.now().toIso8601String();
              final dateString = Constant().formatDate(createdAtString);
              final timeString = Constant().formatTime(createdAtString);

              return ProductOrderDetailsDialogNew(
                userId: firstProduct?.userId ?? "-",
                date: dateString,
                time: timeString,
                barcode: firstProduct?.barcodeImage ?? "",
              );
            },
          );
        },
      );
    });
  }

  // Widget _observerOrders1(BuildContext context) {
  //   return Obx(() {
  //     if (fProductsController.adminOrdersLoading.value) {
  //       return CommonLoader();
  //     }
  //
  //     if (fProductsController.filteredAdminOrdersList.isEmpty) {
  //       return NoDataFound(message: "No orders found");
  //     }
  //
  //     final mappedOrders = fProductsController.filteredAdminOrdersList.map((order) {
  //       final firstProduct = order.products.isNotEmpty ? order.products.first.product : null;
  //       final orderProduct = order.products.isNotEmpty ? order.products.first : null;
  //
  //       return {
  //         "name": firstProduct?.name ?? "Unknown",
  //         "id": "#${order.id}",
  //         "price": "₹${orderProduct?.price.toStringAsFixed(2) ?? "0.00"}/kg",
  //         "stock": "${orderProduct?.quantity ?? 0} kg",
  //         "billing": "₹${order.totalAmount.toStringAsFixed(2)}",
  //         "date": Constant().formatDate("${order.createdAt}"),
  //         "payment": order.paymentStatus,
  //         "status": order.status,
  //       };
  //     }).toList();
  //
  //     final firstOrder = fProductsController.filteredAdminOrdersList.isNotEmpty ? fProductsController.filteredAdminOrdersList.first : null;
  //     final firstProduct = (firstOrder?.products.isNotEmpty ?? false)
  //         ? firstOrder!.products.first.product
  //         : null;
  //
  //     return OrdersOverview(
  //       orders: mappedOrders,
  //       viewBarcodeOnTap: () {
  //         showDialog(
  //           context: context,
  //           builder: (BuildContext context) {
  //
  //             final createdAtString = firstProduct?.createdAt.toIso8601String() ?? DateTime.now().toIso8601String();
  //             final dateString = Constant().formatDate(createdAtString);
  //             final timeString = Constant().formatTime(createdAtString);
  //
  //             return ProductOrderDetailsDialogNew(
  //               userId: firstProduct?.userId ?? "-",
  //               date:dateString,
  //               time:timeString,
  //               barcode: firstProduct?.barcodeImage ?? "",
  //             );
  //           },
  //         );
  //       },
  //     );
  //   });
  // }

}

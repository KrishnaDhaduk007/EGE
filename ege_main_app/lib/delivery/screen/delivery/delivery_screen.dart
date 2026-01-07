import 'dart:convert';

import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/controller/home/delivery_home_controller.dart';
import 'package:ege_main_app/delivery/screen/delivery/delivery_check_order_screen.dart';
import 'package:ege_main_app/delivery/screen/delivery/delivery_order_summary_screen.dart';
import 'package:ege_main_app/delivery/widgets/delivery_common_card.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/common_tabs/common_tabs_filter_bar.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:geocoding/geocoding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DeliveryScreen extends StatefulWidget {
  final bool isStartDelivery;
  final String? orderId;
  final bool showCollectedTab;

  const DeliveryScreen({super.key, this.isStartDelivery = false, this.orderId, this.showCollectedTab = false});

  @override
  State<DeliveryScreen> createState() => _DeliveryScreenState();
}

class _DeliveryScreenState extends State<DeliveryScreen> {
  late final DHomeController dHomeController;
  
  var customerLatitude = Rx<double?>(null);
  var customerLongitude = Rx<double?>(null);
  var isGeocodingLoading = false.obs;

  @override
  void initState() {
    super.initState();
    dHomeController = Get.put(DHomeController(), tag: ApiParams.deliverScreen);
    
    // Show collected tab if coming from collectOrder, otherwise show all orders
    if (widget.showCollectedTab) {
      dHomeController.selectStatusIndex.value = 3; // Collected index
      dHomeController.getDeliveryOrders(status: 'collected');
    } else {
      dHomeController.selectStatusIndex.value = 0;
      dHomeController.getDeliveryOrders(status: 'all');
    }
  }

  Future<void> _getCustomerLocationFromAddress(String address) async {
    if (address.isEmpty) return;

    isGeocodingLoading(true);
    try {
      List<Location> locations = await locationFromAddress(address);
      if (locations.isNotEmpty) {
        customerLatitude.value = locations.first.latitude;
        customerLongitude.value = locations.first.longitude;
      }
    } catch (e) {
      print("Geocoding error: $e");
    } finally {
      isGeocodingLoading(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        showGradient: true,
        title: "Delivery",
        actions: [],
      ),
      body: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _deliveryTabs(),
            Spacing.height(14),
            Expanded(child: _deliverySectionList()),
          ],
        ),
      ),
    );
  }

  // Widget _deliveryTabs() {
  //   return Obx(() => CommonTabsFilterBar(
  //     tabs: dHomeController.deliveryHeaderList,
  //     selectedIndex: dHomeController.selectStatusIndex.value,
  //     onTap: (index) => dHomeController.selectItem(index),
  //   ));
  // }

  Widget _deliveryTabs() {
    return Obx(() => CommonTabsFilterBar(
      tabs: dHomeController.deliveryHeaderList,
      selectedIndex: dHomeController.selectStatusIndex.value,
      onTap: (index) {
        dHomeController.selectItem(index);
        final status = dHomeController.deliveryHeaderList[index].toLowerCase();
        dHomeController.getDeliveryOrders(status: status);
      },
    ));
  }

  Widget _deliverySectionList() {
    return Obx(() {
      if (dHomeController.isOrdersLoading.value) {
        return Center(
          child: Padding(
            padding: EdgeInsets.only(top: 40.0.h),
            child: CommonLoader(),
          ),
        );
      }

      if (dHomeController.deliveryOrders.isEmpty) {
        return Center(
          child: Padding(
            padding: EdgeInsets.only(top: 40.0.h),
            child: NoDataFound(message: "No orders found"),
          ),
        );
      }

      return ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: dHomeController.deliveryOrders.length,
        itemBuilder: (context, index) {
          final order = dHomeController.deliveryOrders[index];
          final product = order.products.isNotEmpty ? order.products[0].product : null;

          return DeliverOrderCard(
            orderName: "Order #${order.id}",
            status: order.trackingStatus,
            productName: product?.name ?? "-",
            imageUrl: product?.images.isNotEmpty == true ? product!.images.first : "",
            quantity: order.products.isNotEmpty ? order.products[0].quantity : 0,
            totalPrice: order.totalAmount,
            // isMoreItems: false,
            isMoreItems: order.products.length > 1,
            distance: order.deliveryDistance,
            buttonText: dHomeController.selectStatusIndex.value == 3 ? AppTexts.startDelivery : AppTexts.checkOrder,
            onPayNow: () {
              if (dHomeController.selectStatusIndex.value == 3) {
                WidgetsBinding.instance.addPostFrameCallback((_) async {
                  // Check if coordinates are already available in the order
                  double? deliveryLatitude = order.customerLatitude ?? order.deliveryAddressId?.latitude;
                  double? deliveryLongitude = order.customerLongitude ?? order.deliveryAddressId?.longitude;
                  
                  // If coordinates are not available, try to get them from address
                  if (deliveryLatitude == null || deliveryLongitude == null) {
                    await _getCustomerLocationFromAddress(order.deliveryAddress ?? '');
                    
                    // Wait a bit for the reactive variables to update
                    await Future.delayed(Duration(milliseconds: 100));
                    
                    // Get updated coordinates
                    deliveryLatitude = customerLatitude.value;
                    deliveryLongitude = customerLongitude.value;
                  }
                  
                  Get.to(() => OrderCheckScreen(
                    isStartDelivery: true,
                    orderId: order.id,
                    deliveryLatitude: deliveryLatitude,
                    deliveryLongitude: deliveryLongitude,
                    deliveryMobileNumber: order.deliveryAddressId?.phone ?? order.user?.mobile,
                  ));
                });
              } else {
                Get.to(() => DOrderSummaryScreen(orderId: order.id, sourceScreen: ApiParams.deliverScreen));
              }
            },
          );
        },
      );
    });
  }

  // Widget _deliveryListView() {
  //   return Expanded(
  //     child: ListView.builder(
  //       shrinkWrap: true,
  //       physics: BouncingScrollPhysics(),
  //       itemCount: orders.length,
  //       itemBuilder: (context, index) {
  //         final order = orders[index];
  //         return DeliverOrderCard(
  //           orderName: order["orderName"],
  //           status: order["status"],
  //           productName: order["productName"],
  //           imageUrl: order["imageUrl"],
  //           quantity: order["quantity"],
  //           totalPrice: order["totalPrice"] ?? 0.0,
  //           isMoreItems: order["moreItem"],
  //           isCarbonShowImage: order["isCarbonShowImage"],
  //           buttonText: isStartDelivery ? "Start Delivery" : "Check Order",
  //           onPayNow: () {
  //             if(isStartDelivery){
  //               Get.to(() => OrderCheckScreen(isStartDelivery: isStartDelivery));
  //             } else {
  //               Get.to(() => DOrderSummaryScreen());
  //             }
  //             },
  //         );
  //       },
  //     ),
  //   );
  // }

}

import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/controller/home/d_home_controller.dart';
import 'package:ege_main_app/delivery/screen/delivery/d_check_order_screen.dart';
import 'package:ege_main_app/delivery/screen/delivery/delivery_order_summary_screen.dart';
import 'package:ege_main_app/delivery/widgets/d_common_card.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/common_tabs/common_tabs_filter_bar.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DeliveryScreen extends StatelessWidget {
  final bool isStartDelivery;
  final DHomeController dHomeController = Get.put(DHomeController());
  final List<Map<String, dynamic>> orders = [
    {
      "orderName": "Order #1001",
      "status": "Pending",
      "productName": "Celery",
      "imageUrl":
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRILWelhEoa4LPmTBqtAJPE3ORWAo8rzHi96Q&s",
      "quantity": 5,
      "totalPrice": 25.50,
      "moreItem": true,
      "isCarbonShowImage": true,
    },
    {
      "orderName": "Order #1002",
      "status": "Collected",
      "productName": "Cucumber",
      "imageUrl":
      "https://www.pngall.com/wp-content/uploads/2016/04/Cucumber-Free-Download-PNG.png",
      "quantity": 10,
      "totalPrice": 98.55,
      "moreItem": false,
      "isCarbonShowImage": false,
    },
    {
      "orderName": "Order #1003",
      "status": "Delivered",
      "productName": "Tomato",
      "imageUrl":
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSwtnlbNoyxiB3RMRh2PdG-vTnaavJO4b5fPA&s",
      "quantity": 8,
      "totalPrice": 50.00,
      "moreItem": false,
      "isCarbonShowImage": false,
    },
    {
      "orderName": "Order #1004",
      "status": "Waiting Payment",
      "productName": "Potato",
      "imageUrl":
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQqqRtr3y6WaOPLFC19UGUSEcGqSJg60Kt0yQ&s",
      "quantity": 12,
      "totalPrice": 100,
      "moreItem": true,
      "isCarbonShowImage": false,
    },
    {
      "orderName": "Order #1002",
      "status": "Collected",
      "productName": "Cucumber",
      "imageUrl":
      "https://www.pngall.com/wp-content/uploads/2016/04/Cucumber-Free-Download-PNG.png",
      "quantity": 10,
      "totalPrice": 98.55,
      "moreItem": false,
      "isCarbonShowImage": false,
    },
    {
      "orderName": "Order #1003",
      "status": "Delivered",
      "productName": "Tomato",
      "imageUrl":
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSwtnlbNoyxiB3RMRh2PdG-vTnaavJO4b5fPA&s",
      "quantity": 8,
      "totalPrice": 50.00,
      "moreItem": false,
      "isCarbonShowImage": false,
    },
    {
      "orderName": "Order #1004",
      "status": "Waiting Payment",
      "productName": "Potato",
      "imageUrl":
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQqqRtr3y6WaOPLFC19UGUSEcGqSJg60Kt0yQ&s",
      "quantity": 12,
      "totalPrice": 100,
      "moreItem": true,
      "isCarbonShowImage": false,
    },
  ];

   DeliveryScreen({super.key,this.isStartDelivery = false});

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
            _deliverySectionList(),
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
        return Padding(
          padding:EdgeInsets.only(top: 40.0.h),
          child: CommonLoader(),
        );
      }

      if (dHomeController.deliveryOrders.isEmpty) {
        return Padding(
            padding:EdgeInsets.only(top: 40.0.h),
            child:NoDataFound(message:"No orders found")
        );
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: dHomeController.deliveryOrders.length,
        itemBuilder: (context, index) {
          final order = dHomeController.deliveryOrders[index];
          final product = order.products.isNotEmpty ? order.products[0].product : null;

          return DeliverOrderCard(
            orderName: "Order #${order.id}",
            status: order.trackingStatus,
            productName: product?.name ?? "Unknown",
            imageUrl: product?.images.isNotEmpty == true ? product!.images.first : "",
            quantity: order.products.isNotEmpty ? order.products[0].quantity : 0,
            totalPrice: order.totalAmount,
            isMoreItems: false,
            // isMoreItems: order.products.length > 1,
            onPayNow: () {
              Get.to(() => DOrderSummaryScreen());
              // Get.to(() => CancelOrderScreen());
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

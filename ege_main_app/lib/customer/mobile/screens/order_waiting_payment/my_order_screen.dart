import 'package:ege_main_app/customer/controller/my_order/my_order_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/my_order_card.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/customer_mobile_order_status_screen.dart';
import 'package:ege_main_app/customer/widgets/c_common_bottom_nav.dart';
import 'package:ege_main_app/delivery/controller/history/delivery_history_controller.dart';
import 'package:ege_main_app/delivery/model/history/delivery_history_model.dart';
import 'package:ege_main_app/customer/mobile/screens/order_waiting_payment/customer_mobile_detail_order_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../home/customer_mobile_home_screen.dart';
import '../wishlish/customer_mobile_wishlist_screen.dart';

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({super.key});

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen> {
  final HistoryController historyController = Get.put(HistoryController());
  final MyOrderController myOrderController = Get.put(MyOrderController());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: AppColors.backGroundColor,
        appBar: CommonAppBar(
          showGradient: true,
          leading: InkWell(
            splashColor: Colors.transparent,
            onTap: () {
              Get.offAll(CustomerMainScreen());
            },
            child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
          ),
          actions: [
            IconButton(
              icon: getSvgImage(ImagePath.notificationSvg, color: AppColors.buttonColor),
              onPressed: () {},
            ),
          ],
          title: AppTexts.myOrder,
        ),
        body: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              child: Row(
                children: myOrderController.filters.asMap().entries.map((entry) {
                  int index = entry.key;
                  var filter = entry.value;
                  return Padding(
                    padding: EdgeInsets.only(right: 8.0.w),
                    child: Obx(() => FilterButton(
                          label: filter['label'],
                          icon: filter['icon'],
                          isHighlighted: myOrderController.selectedFilterIndex.value == index,
                          onTap: () {
                            myOrderController.selectedFilterIndex.value = index;
                          },
                        )),
                  );
                }).toList(),
              ),
            ),
            Expanded(
              child: Obx(() {
                if (historyController.isHistoryLoading.value) {
                  return Padding(padding: EdgeInsets.all(20), child: Center(child: CommonLoader()));
                }

                if (historyController.deliveryHistory.isEmpty) {
                  return Center(child: NoDataFound(message: AppTexts.noOrdersFound));
                }

                List<DeliveryHistoryModel> filteredOrders = myOrderController.filterOrdersByStatus(historyController.deliveryHistory);

                if (filteredOrders.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: () async {
                      historyController.getDeliveryHistory();
                    },
                    child: SingleChildScrollView(
                      physics: AlwaysScrollableScrollPhysics(),
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height * 0.6,
                        child: Center(child: NoDataFound(message: AppTexts.noOrdersFound)),
                      ),
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    historyController.getDeliveryHistory();
                  },
                  child: ListView.builder(
                    physics: AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.all(20.r),
                    itemCount: filteredOrders.length,
                    itemBuilder: (context, index) {
                      return CustomerMobileMyOrderCard(deliveryHistory: filteredOrders[index],orderId:filteredOrders[index].id);
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

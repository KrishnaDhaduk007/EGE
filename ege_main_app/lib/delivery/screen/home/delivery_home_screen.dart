import 'dart:async';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/controller/home/delivery_home_controller.dart';
import 'package:ege_main_app/delivery/screen/delivery/delivery_check_order_screen.dart';
import 'package:ege_main_app/delivery/controller/profile/delivery_profile_controller.dart';
import 'package:ege_main_app/delivery/screen/delivery/delivery_order_summary_screen.dart';
import 'package:ege_main_app/delivery/widgets/delivery_common_card.dart';
import 'package:ege_main_app/farmer/background_container_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/delivery/widgets/delivery_performance_card.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/common_tabs/common_tabs_filter_bar.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';
import 'package:geocoding/geocoding.dart';
import 'package:shimmer/shimmer.dart';

import '../../../customer/mobile/screens/login/mobile_login_screen_1.dart';
import '../../../farmer/screen/login/login_screen.dart';
import '../../../utils/storage.dart';

class DeliveryHomeScreen extends StatefulWidget {
  const DeliveryHomeScreen({super.key});

  @override
  State<DeliveryHomeScreen> createState() => _DeliveryHomeScreenState();
}

class _DeliveryHomeScreenState extends State<DeliveryHomeScreen> {
  final DeliveryHomeController dHomeController = Get.put(DeliveryHomeController(), tag: ApiParams.deliveryHomeScreen);
  final DeliveryProfileController deliveryProfileController = Get.put(DeliveryProfileController());

  var customerLatitude = Rx<double?>(null);
  var customerLongitude = Rx<double?>(null);
  var isGeocodingLoading = false.obs;

  @override
  void initState() {
    super.initState();
    initData();
  }

  @override
  void dispose() {
    super.dispose();
  }

  initData() {
    final storedToken = GetStorageData().getStorage(GetStorageData.authToken);
    if (storedToken == null) {
      Get.offAll(MobileLoginScreen1());
    }
    dHomeController.updateAvailabilityFromProfile();
    dHomeController.getDeliveryStatistics();
    dHomeController.getDailyCapacity();
    dHomeController.getDeliveryOrders(status: "all");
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
      body: BackgroundContainer(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Spacing.height(30),
              _availabilityButton(),
              _statisticsSection(),
              Obx(() {
                return deliveryProfileController.profileData.value?.availability != AppTexts.available
                    || dHomeController.selectStatusIndex.value != 0
                    ? SizedBox.shrink() : _dailyDeliveriesCap();
              }),
              Spacing.height(10),
              _deliveryTabs(),
              _deliverySectionList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _availabilityButton() {
    return Padding(
      padding: AppDimensions.paddingAllMedium,
      child: Obx(() {
        final isProfileAvailable = deliveryProfileController.profileData.value?.availability == AppTexts.available;
        final availabilityStatus = isProfileAvailable ? AppTexts.on : AppTexts.off;

        return CommonButton(
          width: double.infinity,
          text: '${AppTexts.availability} "$availabilityStatus"',
          rightIcon: Padding(
            padding: EdgeInsets.only(left: 90.w),
            child: FlutterSwitch(
              value: isProfileAvailable,
              onToggle: (value) {
                dHomeController.toggleAvailability(value);
              },
              activeColor: AppColors.successActionGreen,
              inactiveColor: AppColors.lightGray,
              toggleColor: AppColors.backGroundColor,
              width: 42.w,
              height: 24.h,
              toggleSize: 24,
              borderRadius: 30.r,
              padding: 2,
            ),
          ),
          onPressed: () {},
        );
      }),
    );
  }

  Widget _statisticsSection() {
    return Obx(
      () {
        final isLoading = dHomeController.isStatisticsLoading.value;
        final getStatisticsData = dHomeController.getStatisticsData.value;

        if (isLoading) {
          return _statisticsShimmer();
        }

        return Padding(
          padding: AppDimensions.paddingAllSmall,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonText(
                    text: AppTexts.statistics,
                    fontSize: AppDimensions.fontXMedium,
                    color: AppColors.backGroundColor,
                    fontWeight: AppFontWeights.bold,
                  ),
                  getSvgImage('more_filter.svg', color: AppColors.backGroundColor, width: 24.w, height: 24.h),
                ],
              ),
              Spacing.height(16),
              Row(
                children: [
                  Expanded(
                    child: PerformanceCard(
                      title: AppTexts.totalDeliveries,
                      value: "₹${getStatisticsData?.totalDeliveries ?? '0'}",
                      change: 0,
                      changeColor: AppColors.primaryPink,
                      image: "shopping_image.svg",
                    ),
                  ),
                  Spacing.width(15),
                  Expanded(
                    child: PerformanceCard(
                      title: AppTexts.pending,
                      value: "${getStatisticsData?.pendingDeliveries ?? '0'}",
                      change: 0,
                      changeColor: AppColors.pinkMagenta,
                      image: "ticket_icon.svg",
                    ),
                  ),
                ],
              ),
              Spacing.height(16),
              Row(
                children: [
                  Expanded(
                    child: PerformanceCard(
                      title: AppTexts.completed,
                      value: "${getStatisticsData?.completedDeliveries ?? '0'}", //value: "12",
                      change: 0,
                      changeColor: AppColors.primaryPink,
                      image: "completed_icon.svg",
                    ),
                  ),
                  Spacing.width(15),
                  Expanded(
                    child: SizedBox.shrink(),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _dailyDeliveriesCap() {
    return Padding(
      padding: AppDimensions.paddingAllMedium,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge - 2, vertical: AppDimensions.paddingMedium),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30.r),
          gradient: LinearGradient(
            colors: [Color(0xffF8C9E1), Color(0xffF9D7E9), Color(0xffFCECF5), Color(0xffFFFDFE)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonText(
              text: AppTexts.dailyDeliveriesCapacity,
              color: AppColors.pinkMagenta,
              fontWeight: AppFontWeights.bold,
              fontSize: AppDimensions.fontSmall,
            ),
            // const Spacer(),
            Row(
              children: [
                _capacityButton(Icons.remove, dHomeController.decrementCapacity, dHomeController.dailyCapacity.value <= 0 ? AppColors.closeColor : AppColors.pinkMagenta),
                Spacing.width(12),
                Obx(() => CommonText(
                      text: "${dHomeController.dailyCapacity.value}",
                      color: AppColors.buttonColor,
                      fontWeight: FontWeight.bold,
                      fontSize: AppDimensions.fontSmall,
                    )),
                Spacing.width(12),
                _capacityButton(Icons.add, () {
                  int maxLimit = dHomeController.deliveryOrders.length;

                  if (dHomeController.dailyCapacity.value >= maxLimit) {
                    Constant().showCommonSnackBar(message: "You cannot set more than $maxLimit deliveries", isError: true);
                    return;
                  }

                  dHomeController.incrementCapacity();
                }, dHomeController.dailyCapacity.value >= dHomeController.deliveryOrders.length ? AppColors.closeColor : AppColors.pinkMagenta),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _capacityButton(IconData icon, VoidCallback onTap, Color color) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 22.w,
        height: 22.h,
        decoration: BoxDecoration(border: Border.all(color: AppColors.countingBorderColor), borderRadius: BorderRadius.circular(6.r)),
        child: Icon(icon, size: 16.sp, color: color),
      ),
    );
  }

  Widget _deliveryTabs() {
    return Obx(() => deliveryProfileController.profileData.value?.availability == AppTexts.offline
        ? Container()
        : CommonTabsFilterBar(
            tabs: dHomeController.deliveryHeaderList,
            selectedIndex: dHomeController.selectStatusIndex.value,
            onTap: (index) => dHomeController.selectItem(index),
          ));
  }

  Widget _deliverySectionList() {
    return Obx(() {
      if (deliveryProfileController.profileData.value?.availability == AppTexts.offline) {
        return Container();
      }

      if (dHomeController.isOrdersLoading.value) {
        return Padding(
          padding: EdgeInsets.only(top: 40.0.h),
          child: CommonLoader(),
        );
      }

      if (dHomeController.deliveryOrders.isEmpty) {
        return Padding(padding: EdgeInsets.only(top: 40.0.h), child: NoDataFound(message: AppTexts.noOrdersFound));
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: dHomeController.selectStatusIndex.value == 0
            ? dHomeController.deliveryOrders.length.clamp(0, dHomeController.dailyCapacity.value)
            : dHomeController.deliveryOrders.length,
        itemBuilder: (context, index) {
          final order = dHomeController.deliveryOrders[index];
          final product = order.products.isNotEmpty ? order.products[0].product : null;

          print("order.deliveryDistance${order.deliveryDistance}");

          return GestureDetector(
            onTap: () {
              Get.to(() => DOrderSummaryScreen(orderId: order.id, sourceScreen: ApiParams.deliveryHomeScreen, distance: order.deliveryDistance ?? 0.0));
            },
            child: DeliverOrderCard(
              orderName: "${AppTexts.order} #${order.id}",
              status: order.trackingStatus,
              productName: product?.name ?? "-",
              imageUrl: product?.images.isNotEmpty == true ? product!.images.first : "",
              quantity: order.products.isNotEmpty ? order.products[0].quantity : 0,
              totalPrice: order.products.first.product.pricePerKg,
              // totalPrice: order.totalAmount,
              // isMoreItems: order.products.length > 1,
              // moreItemsCount: order.products.length > 1 ? order.products.length - 1 : 0,
              buttonText: dHomeController.selectStatusIndex.value == 3 ? AppTexts.startDelivery : AppTexts.checkOrder,
              distance: order.deliveryDistance,
              // distance: order.deliveryDistance,
              onPayNow: () {
                if (dHomeController.selectStatusIndex.value == 3) {
                  WidgetsBinding.instance.addPostFrameCallback((_) async {
                    await _getCustomerLocationFromAddress(order.deliveryAddress ?? '');

                    await Future.delayed(Duration(milliseconds: 100));

                    Get.to(() => OrderCheckScreen(
                          isStartDelivery: true,
                          orderId: order.id,
                          deliveryLatitude: customerLatitude.value,
                          deliveryLongitude: customerLongitude.value,
                          deliveryMobileNumber: order.deliveryAddressId?.phone ?? order.user?.mobile,
                          trackingStatus: order.trackingStatus,
                        ));
                  });
                } else {
                  Get.to(() => DOrderSummaryScreen(orderId: order.id, sourceScreen: ApiParams.deliverScreen, distance: order.deliveryDistance ?? 0.0));
                }
              },
            ),
          );
        },
      );
    });
  }
}

Widget _statisticsShimmer() {
  return Padding(
    padding: AppDimensions.paddingAllSmall,
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Shimmer.fromColors(
              baseColor: Colors.grey[50]!,
              highlightColor: Colors.grey[50]!,
              child: Container(width: 100.w, height: 20.h, color: AppColors.backGroundColor),
            ),
            Shimmer.fromColors(
              baseColor: Colors.grey[50]!,
              highlightColor: Colors.grey[50]!,
              child: Container(width: 24.w, height: 24.h, color: AppColors.backGroundColor),
            ),
          ],
        ),
        Spacing.height(16),
        Row(
          children: List.generate(2, (index) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: index == 0 ? 15.w : 0),
                child: Shimmer.fromColors(
                  baseColor: Colors.grey[50]!,
                  highlightColor: Colors.grey[50]!,
                  child: Container(
                    height: 100.h,
                    decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(12.r)),
                  ),
                ),
              ),
            );
          }),
        ),
        Spacing.height(16),
        Row(
          children: List.generate(2, (index) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: index == 0 ? 15.w : 0),
                child: Shimmer.fromColors(
                  baseColor: Colors.grey[50]!,
                  highlightColor: Colors.grey[50]!,
                  child: Container(
                    height: 100.h,
                    decoration: BoxDecoration(color: AppColors.backGroundColor, borderRadius: BorderRadius.circular(12.r)),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    ),
  );
}

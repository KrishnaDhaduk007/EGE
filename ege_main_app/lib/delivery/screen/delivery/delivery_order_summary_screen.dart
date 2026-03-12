import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/states/cancel_order_screen.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_map_preview_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/controller/home/delivery_home_controller.dart';
import 'package:ege_main_app/delivery/model/delivery_order/order_detail_model.dart';
import 'package:ege_main_app/delivery/screen/delivery/delivery_check_order_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:geocoding/geocoding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DOrderSummaryScreen extends StatefulWidget {
  final String orderId;
  final double distance;
  final String? sourceScreen;

  const DOrderSummaryScreen({super.key, required this.orderId, this.sourceScreen, required this.distance});

  @override
  State<DOrderSummaryScreen> createState() => _DOrderSummaryScreenState();
}

class _DOrderSummaryScreenState extends State<DOrderSummaryScreen> {
  late final DeliveryHomeController dHomeController;
  
  var customerLatitude = Rx<double?>(null);
  var customerLongitude = Rx<double?>(null);
  var isGeocodingLoading = false.obs;

  @override
  void initState() {
    super.initState();
    try {
      dHomeController = Get.find<DeliveryHomeController>(tag: widget.sourceScreen == ApiParams.deliveryHomeScreen ? ApiParams.deliveryHomeScreen : ApiParams.deliverScreen);
    } catch (e) {
      final tag = widget.sourceScreen == ApiParams.deliveryHomeScreen ? ApiParams.deliveryHomeScreen : ApiParams.deliverScreen;
      dHomeController = Get.put(DeliveryHomeController(), tag: tag);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      dHomeController.getOrderDetails(orderId: widget.orderId);
    });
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
          onTap: Get.back,
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        showGradient: true,
        title: "Order Summary",
        actions: [],
      ),
      body: Obx(() {
        if (dHomeController.isOrderDetailLoading.value) {
          return Center(
            child: Padding(
              padding: EdgeInsets.only(top: 40.0.h),
              child: CommonLoader(),
            ),
          );
        }

        final orderDetail = dHomeController.orderDetail.value?.order;
        if (orderDetail == null) {
          return Center(
            child:NoDataFound(message:"Order details not available")
          );
        }

        WidgetsBinding.instance.addPostFrameCallback((_) {
          _getCustomerLocationFromAddress(orderDetail.deliveryAddress);
        });

        return Padding(
          padding: EdgeInsets.all(20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: AppTexts.purchasedItem,
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.bold,
                  color: AppColors.buttonColor,
                ),
                Spacing.height(20),
                _productImages(orderDetail),
                Divider(color: AppColors.lightXGray),
                Spacing.height(4),
                CommonText(
                  text: AppTexts.customerAndOrderDetails,
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.bold,
                  color: AppColors.buttonColor,
                ),
                Spacing.height(16),
                _customerDetails(orderDetail),
                Spacing.height(18),
                CommonText(
                  text: AppTexts.deliveryAddress,
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.bold,
                  color: AppColors.buttonColor,
                ),
                Spacing.height(20),
                _deliveryAddress(orderDetail),
                Spacing.height(35),
                _collectAcceptDeliveryButton(orderDetail),
                Spacing.height(16),
                _declineDeliveryButton(),
                Spacing.height(20),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _productImages(OrderDetail orderDetail) {
    return Column(
      children: orderDetail.products.map((product) {
        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Row(
            children: [
              Container(
                height: 70.h,
                width: 63.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: Colors.grey[300],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: product.product.images.isNotEmpty
                      ? Image.network(
                          product.product.images.first,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: Colors.grey[300],
                            child: Icon(
                              Icons.broken_image_outlined,
                              color: AppColors.blueLightGray,
                            ),
                          ),
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              color: Colors.grey[300],
                              child: Center(
                                child: CircularProgressIndicator(
                                  value: loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                      : null,
                                  strokeWidth: 2,
                                ),
                              ),
                            );
                          },
                        )
                      : Container(
                          color: Colors.grey[300],
                          child: Icon(
                            Icons.image_outlined,
                            color: AppColors.blueLightGray,
                          ),
                        ),
                ),
              ),
              Spacing.width(12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonText(
                    text: product.product.name,
                    fontSize: AppDimensions.fontSmall+2,
                    color: AppColors.buttonColor,
                    fontWeight: AppFontWeights.bold
                  ),
                  CommonText(
                      text: '${AppTexts.quantity}: ${product.quantity} ${AppTexts.kgCap}',
                      fontSize: AppDimensions.fontSmall,
                      color: AppColors.buttonColor,
                      fontWeight: AppFontWeights.medium
                  ),
                  CommonText(
                      text: '${AppTexts.earningOnOrder}: ₹${product.price.toStringAsFixed(2)}',
                      fontSize: AppDimensions.fontSmall+1,
                      color: AppColors.buttonColor,
                      fontWeight: AppFontWeights.bold
                  ),
                ],
              )
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _customerDetails(OrderDetail orderDetail) {
    final details = [
      {"label": "Customer Name", "value": orderDetail.user.fullName, "hasIcon": false},
      {"label": "Contact Number", "value": orderDetail.deliveryAddressId?.phone ?? orderDetail.user.mobile, "hasIcon": true},
      {"label": "Total Distance", "value": "${widget.distance.toStringAsFixed(2) ?? '0.0'}km", "hasIcon": false},
      // {"label": "Total Distance", "value": "${orderDetail.deliveryDistance?.toStringAsFixed(2) ?? '0.0'}km", "hasIcon": false},
      {"label": "Payment Collection", "value": "₹${orderDetail.totalAmount.toStringAsFixed(2)}", "hasIcon": false},
    ];

    return Column(
      children: details.map((item) {
        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: "${item['label']}",
                fontSize: AppDimensions.fontSmall,
                fontWeight: AppFontWeights.medium,
                color: AppColors.buttonColor,
              ),
              Row(
                children: [
                  if (item['hasIcon'] == true) 
                    Padding(padding: EdgeInsets.only(right: 4.w), child: getSvgImage("call.svg")),
                  CommonText(
                    text: "${item['value']}",
                    fontSize: AppDimensions.fontSmall,
                    fontWeight: AppFontWeights.semiBold,
                    color: AppColors.buttonColor,
                  )
                ]
              )
            ]
          )
        );
      }).toList(),
    );
  }

  Widget _deliveryAddress(OrderDetail orderDetail) {
    return Obx(() {
      final deliveryLatitude = customerLatitude.value;
      final deliveryLongitude = customerLongitude.value;

      return InkWell(
        onTap: () async {
          if (orderDetail.deliveryAddress.isEmpty) {
            Constant().showCommonSnackBar(message: AppTexts.deliveryAddressNotAvailable,isError: true);
            return;
          }
          
          // If coordinates are not available yet, try to get them first
          if (deliveryLatitude == null || deliveryLongitude == null) {
            await _getCustomerLocationFromAddress(orderDetail.deliveryAddress);
            
            // Wait a bit for the reactive variables to update
            await Future.delayed(Duration(milliseconds: 100));
            
            // Get updated coordinates
            final updatedLatitude = customerLatitude.value;
            final updatedLongitude = customerLongitude.value;

            print("updatedLatitude==$deliveryLatitude");
            print("updatedLongitude==$deliveryLongitude");
            
            Get.to(() => OrderCheckScreen(
              orderId: orderDetail.id,
              deliveryLatitude: updatedLatitude,
              deliveryLongitude: updatedLongitude,
              deliveryMobileNumber: orderDetail.deliveryAddressId?.phone ?? orderDetail.user.mobile,
              sourceScreen: widget.sourceScreen,trackingStatus: orderDetail.trackingStatus,
            ));
          } else {
            print("deliveryLatitude==$deliveryLatitude");
            print("deliveryLongitude==$deliveryLongitude");

            // Coordinates are already available, navigate directly
            Get.to(() => OrderCheckScreen(
              orderId: orderDetail.id,
              deliveryLatitude: deliveryLatitude,
              deliveryLongitude: deliveryLongitude,
              deliveryMobileNumber: orderDetail.deliveryAddressId?.phone ?? orderDetail.user.mobile,
              sourceScreen: widget.sourceScreen,trackingStatus: orderDetail.trackingStatus,
            ));
          }
        },
        child: Row(
          children: [
            SizedBox(
              height: 64.h,
              width: 74.w,
              child: isGeocodingLoading.value
                  ? Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: AppColors.blueGrey,
                      ),
                      child: Center(
                        child: CircularProgressIndicator(strokeWidth: 2.w, valueColor: AlwaysStoppedAnimation<Color>(AppColors.pinkMagenta)),
                      ),
                    )
                  : deliveryLatitude != null && deliveryLongitude != null
                      ? MapPreviewCard(
                          latitude: deliveryLatitude,
                          longitude: deliveryLongitude,
                          // markerLabel: 'Customer',
                        )
                      : Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            color: Colors.grey[300]
                          ),
                          child: Center(
                            child: Icon(
                              Icons.location_off,
                              color: AppColors.blueLightGray,
                              size: 24.sp,
                            ),
                          ),
                        ),
            ),
            Spacing.width(12),
            Expanded(
              child: CommonText(
                text: orderDetail.deliveryAddress.isNotEmpty ? orderDetail.deliveryAddress : 'Address not available',
                fontSize: AppDimensions.fontSmall,
                fontWeight: AppFontWeights.semiBold,
                color: AppColors.buttonColor,
              ),
            ),
            Icon(Icons.chevron_right, color: AppColors.buttonColor),
          ],
        ),
      );
    });
  }

  Widget _collectAcceptDeliveryButton(OrderDetail orderDetail) {
    return Obx(() {
      return CommonButton(
        width: double.infinity,
        text: dHomeController.collectOrderLoading.value ? 'Processing...' : 'Collect & Accept Delivery',
        backgroundColor: AppColors.pinkMagenta,
        isLoading: dHomeController.collectOrderLoading.value,
        textColor: AppColors.backGroundColor,
        onPressed:() {
         dHomeController.collectOrder(orderId: orderDetail.id);
              },
      );
    });
  }

  Widget _declineDeliveryButton() {
    return CommonButton(
      width: double.infinity,
      text: 'Decline Delivery',
      backgroundColor: AppColors.backGroundColor,
      textColor: AppColors.pinkMagenta,
      borderColor: AppColors.pinkMagenta,
      onPressed: () {
        Get.to(() => CancelOrderScreen(orderId: widget.orderId, sourceScreen: widget.sourceScreen));
      },
    );
  }
}

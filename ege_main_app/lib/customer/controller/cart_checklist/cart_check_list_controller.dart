import 'package:ege_main_app/api_service/api_params.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/utils/constant.dart';
import '../../../customer/controller/cart/cart_controller.dart';
import '../../../customer/mobile/screens/checkout/checkout_success_screen.dart';

class CartCheckListController extends GetxController {
  RxMap<String, int> itemQuantities = <String, int>{}.obs;
  RxBool rxValue = false.obs;
  var isCheckoutLoading = false.obs;
  
  // Store checkout data
  RxString selectedDeliveryAddressId = ''.obs;
  RxString selectedDeliverySpeed = ''.obs;

  List<Map<String, dynamic>> items = [
    {'id': 'celery', 'name': 'Celery', 'price': 4.36, 'quantity_text': '1 kg'},
    {'id': 'tomato', 'name': 'Tomato', 'price': 3.50, 'quantity_text': '500g'},
    {'id': 'carrot', 'name': 'Carrot', 'price': 2.80, 'quantity_text': '1 kg'},
  ];

  // @override
  // void onInit() {
  //   super.onInit();
  // }

  // Store checkout data for payment controller
  void setCheckoutData({
    required String deliveryAddressId,
    required String deliverySpeed,
  }) {
    selectedDeliveryAddressId.value = deliveryAddressId;
    selectedDeliverySpeed.value = deliverySpeed;
  }

  void checkoutPayment({
    required String deliveryAddressId,
    required String deliverySpeed,
    required String paymentMethod,
  }) {
    isCheckoutLoading(true);
    
    final CartController cartController = Get.find<CartController>();

    List<Map<String, dynamic>> products = cartController.getCartList.map((item) {
      return {
        ApiParams.product: item.product.id,
        ApiParams.quantity: item.quantity,
      };
    }).toList();

    final requestBody = {
      ApiParams.products: products,
      ApiParams.deliveryAddressId: deliveryAddressId,
      ApiParams.deliverySpeed: deliverySpeed,
      ApiParams.paymentMethod: paymentMethod,
    };


    ApiClient().postRequest(
      url: ApiConstant.ordersPaymentUrl,
      body: requestBody,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = data as Map<String, dynamic>;
          String message = response['message'] ?? 'Checkout session created successfully';

            // verifyPayment(
            //   razorpayOrderId: response.orderId!,
            //   razorpayPaymentId: response.paymentId!,
            //   razorpaySignature: response.signature!,
            // );
          Constant().showCommonSnackBar(message: message, isError: false);
          isCheckoutLoading(false);
          
          Get.to(() => CheckoutSuccessScreen());
          },
        onErrorCallback: (error, statusCode) {
          isCheckoutLoading(false);
          Constant().showCommonSnackBar(message: error, isError: true);
        },
      ),
    );
  }

  void verifyPayment({
    required String razorpayOrderId,
    required String razorpayPaymentId,
    required String razorpaySignature,
  }) {
    isCheckoutLoading(true);
    
    final requestBody = {
      ApiParams.razorpayOrderId: razorpayOrderId,
      ApiParams.razorpayPaymentId: razorpayPaymentId,
      ApiParams.razorpaySignature: razorpaySignature,
    };

    ApiClient().postRequest(
      url: ApiConstant.paymentVerifyUrl,
      body: requestBody,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = data as Map<String, dynamic>;
          String message = response['message'] ?? 'Payment verified successfully';
          
          Constant().showCommonSnackBar(message: message, isError: false);
          isCheckoutLoading(false);
          
          // Navigate to success screen after verification
          Get.to(() => CheckoutSuccessScreen());
        },
        onErrorCallback: (error, statusCode) {
          isCheckoutLoading(false);
          Constant().showCommonSnackBar(message: error, isError: true);
        },
      ),
    );
  }

  void checkoutOrder({String? status,String? paymentStatus,String? paymentType,String? pinCode }) {
    isCheckoutLoading(true);
    
    final CartController cartController = Get.find<CartController>();
    
    List<Map<String, dynamic>> products = cartController.getCartList.map((item) {
      return {
        ApiParams.product: item.product.id,
        ApiParams.quantity: item.quantity,
      };
    }).toList();


    ApiClient().postRequest(
      url: ApiConstant.ordersUrl,
      body: {
        ApiParams.products: products,
        ApiParams.status:status,
        ApiParams.paymentStatus: paymentStatus,
        ApiParams.paymentType: paymentType,
        ApiParams.pincode: pinCode,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = data as Map<String, dynamic>;
          String message = response['message'] ?? 'Order placed successfully';

          Constant().showCommonSnackBar(message: message, isError: false);
          cartController.getCartData();
          
          isCheckoutLoading(false);
        },
        onErrorCallback: (error, statusCode) {
          isCheckoutLoading(false);
          Constant().showCommonSnackBar(message: error, isError: true);
        },
      ),
    );
  }
}

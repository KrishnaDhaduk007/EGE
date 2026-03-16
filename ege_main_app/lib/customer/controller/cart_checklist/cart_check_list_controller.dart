import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/models/subscription/subscribe_plan_request_model.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/utils/constant.dart';

import '../../../farmer/controller/payment/farmer_payment_controller.dart';
import '../../mobile/screens/checkout/checkout_success_screen.dart';
import '../profile/profile_controller.dart';
import '../subscription/subscription_controller.dart';


class CartCheckListController extends GetxController {
  RxMap<String, int> itemQuantities = <String, int>{}.obs;
  RxBool rxValue = false.obs;
  var isCheckoutLoading = false.obs;
  final PaymentController paymentController = Get.put(PaymentController());
  final SubscriptionController subscriptionController = Get.put(SubscriptionController());

  RxBool isSubscriptionPayment = false.obs;
  RxString currentSubscriptionPlanId = ''.obs;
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
    required bool isSubcribe,
    required String subscriptionPlanId,
  }) {
    isCheckoutLoading(true);

    isSubscriptionPayment.value = isSubcribe;
    currentSubscriptionPlanId.value = subscriptionPlanId;

    final CartController cartController = Get.find<CartController>();
    final ProfileController profileController = Get.find<ProfileController>();

    List<Map<String, dynamic>> products = [];
    Map<String, dynamic> requestBody = {};
    if (isSubcribe) {
       requestBody = {
        ApiParams.subscriptionPlanId: subscriptionPlanId,
        ApiParams.deliveryAddressId: deliveryAddressId,
        ApiParams.deliverySpeed: deliverySpeed,
        ApiParams.paymentMethod: paymentMethod,
      };

    } else {
      products = cartController.getCartList.map((item) {
        return {
          ApiParams.product: item.product.id,
          ApiParams.quantity: item.quantity,
        };
      }).toList();

       requestBody = {
        ApiParams.products: products,
        ApiParams.deliveryAddressId: deliveryAddressId,
        ApiParams.deliverySpeed: deliverySpeed,
        ApiParams.paymentMethod: paymentMethod,
      };
    }



    ApiClient().postRequest(
      url: ApiConstant.ordersPaymentUrl,
      body: requestBody,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = data as Map<String, dynamic>;
          String razorpayOrderId = response['razorpayOrder']['id'];
          int amount = response['razorpayOrder']['amount'];

          final customerType = profileController.profileData.value?.customerType ?? ApiParams.b2b;
          int finalAmount;
          if (customerType == ApiParams.b2c) {
            final b2cSubtotal = cartController.calculateB2CSubtotal(customerType);
            final b2cGrandTotal = cartController.calculateB2CGrandTotal(customerType, b2cSubtotal);
           finalAmount = (b2cGrandTotal * 100).toInt();
          } else {
            finalAmount = amount * 100;
          }

          paymentController.openCheckout(
            amount: finalAmount,
            orderId: razorpayOrderId,
          );

          isCheckoutLoading(false);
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
    required bool isSubcribe,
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

          String currentTime = DateTime.now().toIso8601String();

          Constant().showCommonSnackBar(message: message, isError: false);
          isCheckoutLoading(false);

          if(isSubcribe){
            if (subscriptionController
                .subscriptionPlansData
                .value
                ?.subscriptionPlans
                ?.isNotEmpty ==
                true) {
              String planId = currentSubscriptionPlanId.value;
              final subscriptionRequest =
              SubscribePlanRequestModel(
                startDate: currentTime,
                deliveryAddress:
                "123 Main St, City",
                pincode: "123456",
                customerContactNumber:
                "9876543210",
                paymentMethod: "cash_on_delivery",
              );

              subscriptionController
                  .subscribePlan(
                requestData: subscriptionRequest,
                subscriptionsId: planId,
              );
            } else {
              Constant().showCommonSnackBar(
                  message:
                  "No subscription plans availa ble",
                  isError: true);
            }
            subscriptionController.isSubscribeLoading(false);
          }else{
            Get.to(() => CheckoutSuccessScreen());
          }
        },
        onErrorCallback: (error, statusCode) {
          isCheckoutLoading(false);
          subscriptionController.isSubscribeLoading(false);
          Constant().showCommonSnackBar(message: error, isError: true);
        },
      ),
    );
  }

  // void checkoutOrder({String? status,String? paymentStatus,String? paymentType,String? pinCode }) {
  //   isCheckoutLoading(true);
  //
  //   final CartController cartController = Get.find<CartController>();
  //
  //   List<Map<String, dynamic>> products = cartController.getCartList.map((item) {
  //     return {
  //       ApiParams.product: item.product.id,
  //       ApiParams.quantity: item.quantity,
  //     };
  //   }).toList();
  //
  //
  //   ApiClient().postRequest(
  //     url: ApiConstant.ordersUrl,
  //     body: {
  //       ApiParams.products: products,
  //       ApiParams.status:status,
  //       ApiParams.paymentStatus: paymentStatus,
  //       ApiParams.paymentType: paymentType,
  //       ApiParams.pinCode: pinCode,
  //     },
  //     listener: CommonApiResponseListener(
  //       onSuccessCallback: (data) {
  //         final response = data as Map<String, dynamic>;
  //         String message = response['message'] ?? 'Order placed successfully';
  //
  //         Constant().showCommonSnackBar(message: message, isError: false);
  //         cartController.getCartData();
  //
  //         isCheckoutLoading(false);
  //       },
  //       onErrorCallback: (error, statusCode) {
  //         isCheckoutLoading(false);
  //         Constant().showCommonSnackBar(message: error, isError: true);
  //       },
  //     ),
  //   );
  // }
}

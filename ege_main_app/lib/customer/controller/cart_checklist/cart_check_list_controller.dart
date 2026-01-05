import 'package:ege_main_app/api_service/api_params.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/utils/constant.dart';
import '../../../customer/controller/cart/cart_controller.dart';

class CartCheckListController extends GetxController {
  RxMap<String, int> itemQuantities = <String, int>{}.obs;
  RxBool rxValue = false.obs;
  var isCheckoutLoading = false.obs;

  List<Map<String, dynamic>> items = [
    {'id': 'celery', 'name': 'Celery', 'price': 4.36, 'quantity_text': '1 kg'},
    {'id': 'tomato', 'name': 'Tomato', 'price': 3.50, 'quantity_text': '500g'},
    {'id': 'carrot', 'name': 'Carrot', 'price': 2.80, 'quantity_text': '1 kg'},
  ];

  // @override
  // void onInit() {
  //   super.onInit();
  // }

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

    ApiClient().postRequest(
      url: ApiConstant.ordersPaymentUrl,
      body: {
        ApiParams.products: products,
        ApiParams.deliveryAddressId: deliveryAddressId,
        ApiParams.deliverySpeed: deliverySpeed,
        ApiParams.paymentMethod: paymentMethod,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = data as Map<String, dynamic>;
          String message = response['message'] ?? 'Payment checkout initiated successfully';
          
          Constant().showCommonSnackBar(message: message, isError: false);
          isCheckoutLoading(false);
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

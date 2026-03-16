import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../api_service/api_client.dart';
import '../../../api_service/api_const.dart';
import '../../../api_service/api_listener.dart';
import '../../../api_service/api_params.dart';
import '../../../utils/constant.dart';
import '../../models/coupon/get_coupon.dart';
import '../../models/coupon/coupon_count_model.dart';

class CheckOutController extends GetxController {
  final selectedPaymentMethod = ''.obs;
  final selectedBillingAddress = ''.obs;
  final RxBool isGetCouponLoading = false.obs;
  final RxBool isCouponValidateLoading = false.obs;

  final List<Map<String, dynamic>> paymentMethods = [
    {
      'title': 'UPI',
      'subtitle': 'random123@upi',
      'icon': Icons.account_balance_wallet,
      'image': "upi.svg",
      'iconColor': Colors.orange,
      'bgColor': Colors.orangeAccent.shade100,
    },
    {
      'title': 'Credit/Debit Card',
      'subtitle': 'xxxx 5689',
      'icon': Icons.credit_card,
      'image': "debit_card.svg",
      'iconColor': Colors.blue,
      'bgColor': Colors.blueAccent.shade100,
    },
  ];

  final List<Map<String, dynamic>> billingAddress = [
    {
      'title': 'Jackson C.',
      'subtitle': '1234 Oakwood Drive,Springfield, IL 62701 - United States',
      // 'icon': "home-address.svg",
      'icon': Icons.home,
      'image': "home-address.svg",
    },
  ];

  final List<Map<String, dynamic>> paymentMethodsList = [
    {
      'title': 'UPI',
      'subtitle': 'random123@upi',
      'icon': "wallet_new.svg",
      // 'icon': "upi.svg",
      'iconColor': Colors.orange,
      'bgColor': Colors.orangeAccent.shade100,
    },
    {
      'title': 'Gpay',
      'subtitle': 'Set Gpay for payment',
      'icon': "Gpay.svg",
      'iconColor': Colors.blue,
      'bgColor': Colors.blueAccent.shade100,
    },
    {
      'title': 'Phonepe',
      'subtitle': 'Set Phonepe for payment',
      'icon': "phonepe.svg",
      'iconColor': Colors.blue,
      'bgColor': Colors.blueAccent.shade100,
    },
    // Add more methods here if needed
  ];

  var validatedCouponData = Rxn<Map<String, dynamic>>();
  final List<Map<String, dynamic>> debitCreditCardList = [
    {
      'title': 'Credit/Debit Card',
      'subtitle': 'Add New Card',
      'icon': "card.svg",
    },
    {
      'title': 'Mastercard',
      'subtitle': 'xxx 5689',
      'icon': "mastercard.svg",
    },
    // Add more methods here if needed
  ];

  final TextEditingController cardNumber = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController cardNameController = TextEditingController();

  final TextEditingController upiNameController = TextEditingController();

  RxBool isSelected = false.obs;

  RxBool verifyUPICheck = false.obs;
  RxBool upiCheck = false.obs;
  var getCouponsData = Rx<GetCoupons?>(null);
  var couponCountData = Rx<CouponCount?>(null);
  final RxBool isCouponCountLoading = false.obs;

  final TextEditingController promoCodeController = TextEditingController();

  int selectedPromoIndex = 0;

  final List<Map<String, dynamic>> promoList = [
    {
      'icon': "money.svg",
      'title': 'Cashback',
      'discount': 'Up to 50%',
      'validity': 'Valid until July 14, 2022',
    },
    {
      'icon': "money.svg",
      'title': 'Free Shipping',
      'discount': 'Up to ₹12',
      'validity': 'End in 12 hours',
    },
    {
      'icon': "money.svg",
      'title': 'Discount',
      'discount': 'Up to 20%',
      'validity': 'Valid until July 15, 2022',
    },
    {
      'icon': "money.svg",
      'title': 'Cashback',
      'discount': 'Up to 50%',
      'validity': 'Valid until July 15, 2022',
    },
  ];

  void getCoupon(double orderAmount) {
    isGetCouponLoading(true);

    String bestSellersUrl = "${ApiConstant.couponsUrl}?orderAmount=$orderAmount";

    print("bestSellersUrl====${bestSellersUrl}");

    ApiClient().getRequest(
      url: bestSellersUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          getCouponsData.value = GetCoupons.fromJson(data as Map<String, dynamic>);
          isGetCouponLoading(false);
        },
        onErrorCallback: (message, statusCode) {
          isGetCouponLoading(false);
        },
      ),
    );
  }

  void postCouponValidate({
    required String code,
    required double orderAmount,
  }) {
    isCouponValidateLoading(true);
    
    ApiClient().postRequest(
      url: ApiConstant.couponsValidateUrl,
      body: {
        ApiParams.code: code,
        ApiParams.orderAmount: orderAmount,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isCouponValidateLoading(false);
          try {
            if (data != null && data is Map<String, dynamic>) {
              validatedCouponData.value = data;
              String message = data['message'] ?? 'Coupon validated successfully';
              Constant().showCommonSnackBar(message: message);
            } else {
              Constant().showCommonSnackBar(message: "Invalid coupon response", isError: true);
            }
          } catch (e) {
            Constant().showCommonSnackBar(message: "Error processing coupon", isError: true);
          }
        },
        onErrorCallback: (error, statusCode) {
          isCouponValidateLoading(false);
          validatedCouponData.value = null;
          Constant().showCommonSnackBar(message: error, isError: true);
        },
      ),
    );
  }

  void getAvailableCouponCount() {
    isCouponCountLoading(true);

    ApiClient().getRequest(
      url: ApiConstant.couponsCountUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          couponCountData.value = CouponCount.fromJson(data as Map<String, dynamic>);
          isCouponCountLoading(false);
        },
        onErrorCallback: (message, statusCode) {
          isCouponCountLoading(false);
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  @override
  void onClose() {
    cardNumber.dispose();
    dateController.dispose();
    numberController.dispose();
    cardNameController.dispose();
    upiNameController.dispose();
    promoCodeController.dispose();
    super.onClose();
  }
}

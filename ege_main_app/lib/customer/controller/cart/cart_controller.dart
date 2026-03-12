import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/mobile/screens/cart%20_checklist/customer_mobile_cart_checklist_screen.dart';
import 'package:ege_main_app/customer/models/cart/get_cart_model.dart';
import 'package:ege_main_app/customer/models/coupon/get_coupon.dart';
import 'package:ege_main_app/model/rating/rating_model.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/api_service/api_listener.dart';

class CartController extends GetxController {
  var getCartList = <CartItemModel>[].obs;
  var cartResponseData = Rxn<GetCartModel>();
  var addCartList = Rxn<CartItemModel>();
  var totalAmount = 0.0.obs;
  var deliveryFee = 0.0.obs;
  var discountAmount = 0.0.obs;
  var finalAmount = 0.0.obs;
  var totalCo2Savings = 0.0.obs;
  var selectedCoupon = Rxn<Coupon>();
  var isCartLoading = false.obs;
  var isAddToCartLoading = false.obs;
  var isPutCartLoading = false.obs;
  var loadingProductId = ''.obs;

  /// Calculate B2C Subtotal (sum of all items with B2C pricing)
  double calculateB2CSubtotal(String customerType) {
    double subtotal = 0.0;
    for (var item in getCartList) {
      final price = Constant.calculatePriceByCustomerType(
        customerType: customerType,
        pricePerKg: item.product.pricePerKg,
        retailMarkupPercent: item.product.retailMarkupPercent ?? 0,
      );
      subtotal += price * item.quantity.toDouble();
    }
    return subtotal;
  }

  /// Calculate B2C Grand Total
  double calculateB2CGrandTotal(String customerType, double b2cSubtotal) {
    final discount = cartResponseData.value?.discount ?? 0.0;
    final subtotalAfterDiscount = b2cSubtotal - discount;
    // Free delivery above 599
    final delivery = b2cSubtotal >= 599 ? 0.0 : 80.0;
    return subtotalAfterDiscount + delivery;
  }

  void getCartData() {
    isCartLoading(true);
    ApiClient().getRequest(
      url: ApiConstant.cartUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final cartResponse = GetCartModel.fromJson(data as Map<String, dynamic>);
          cartResponseData.value = cartResponse;
          getCartList.value = cartResponse.cart;
          totalAmount.value = cartResponse.totalAmount.toDouble();
          deliveryFee.value = cartResponse.deliveryFee.toDouble();
          _calculateFinalAmount();
          isCartLoading(false);
        },
        onErrorCallback: (code, message) {
          isCartLoading(false);
        },
      ),
    );
  }

  void _calculateFinalAmount() {
    print("=== CALCULATING FINAL AMOUNT ===");
    print("Selected Coupon: ${selectedCoupon.value?.code}");
    print("Total Amount: ${totalAmount.value}");
    print("Discount Amount: ${discountAmount.value}");
    
    if (selectedCoupon.value != null) {
      finalAmount.value = totalAmount.value - discountAmount.value;
      print("Final Amount (with discount): ${finalAmount.value}");
    } else {
      finalAmount.value = totalAmount.value;
      discountAmount.value = 0.0;
      print("Final Amount (no discount): ${finalAmount.value}");
    }
    print("=== END FINAL AMOUNT CALCULATION ===");
  }

  void applyCoupon(Coupon coupon) {
    print("=== APPLYING COUPON ===");
    print("Coupon Code: ${coupon.code}");
    print("Coupon Discount Type: ${coupon.discountType}");
    print("Coupon Discount Value: ${coupon.discountValue}");
    print("Current Total Amount: ${totalAmount.value}");
    print("Min Order Amount Required: ${coupon.minOrderAmount}");
    
    if (totalAmount.value >= (coupon.minOrderAmount ?? 0)) {
      selectedCoupon.value = coupon;
      
      if (coupon.discountType == 'percentage') {
        if (coupon.discountValue == null) {
          discountAmount.value = 0.0;
        } else {
          discountAmount.value = (totalAmount.value * coupon.discountValue! / 100);
          print("Percentage Discount Calculated: ${discountAmount.value}");
          // Apply max discount limit if specified
          if (coupon.maxDiscountAmount != null && coupon.maxDiscountAmount! > 0 && discountAmount.value > coupon.maxDiscountAmount!) {
            discountAmount.value = coupon.maxDiscountAmount!.toDouble();
            print("Discount capped at max amount: ${discountAmount.value}");
          }
        }
      } else {
        // Fixed amount discount
        discountAmount.value = coupon.discountValue?.toDouble() ?? 0.0;
        print("Fixed Discount Applied: ${discountAmount.value}");
      }
      
      _calculateFinalAmount();
      print("Final Amount after discount: ${finalAmount.value}");
      Constant().showCommonSnackBar(message: "Coupon applied successfully! Discount: ₹${discountAmount.value.toStringAsFixed(0)}", isError: false);
    } else {
      print("Coupon application failed: Minimum order amount not met");
      Constant().showCommonSnackBar(message: "Minimum order amount ₹${coupon.minOrderAmount ?? 0} required", isError: true);
    }
    print("=== END COUPON APPLICATION ===");
  }

  void applyValidatedCoupon(Coupon coupon, double validatedDiscount, double originalAmount, double finalAmountValue) {
    print("=== APPLYING VALIDATED COUPON ===");
    print("Coupon: $coupon");
    print("Coupon Code: ${coupon.code}");
    print("Validated Discount: $validatedDiscount");
    print("Original Amount: $originalAmount");
    print("Final Amount: $finalAmountValue");
    
    try {
      selectedCoupon.value = coupon;
      discountAmount.value = validatedDiscount;
      totalAmount.value = originalAmount;
      finalAmount.value = finalAmountValue;
      
      print("Coupon applied with validated amounts!");
      print("Selected Coupon: ${selectedCoupon.value?.code}");
      print("Discount Amount: ${discountAmount.value}");
      print("Total Amount: ${totalAmount.value}");
      print("Final Amount: ${finalAmount.value}");
      
      Constant().showCommonSnackBar(message: "Coupon applied successfully! Discount: ₹${discountAmount.value.toStringAsFixed(0)}", isError: false);
    } catch (e) {
      print("Error applying validated coupon: $e");
      print("Stack trace: ${StackTrace.current}");
      Constant().showCommonSnackBar(message: "Error applying coupon", isError: true);
    }
    print("=== END VALIDATED COUPON APPLICATION ===");
  }

  void removeCoupon() {
    selectedCoupon.value = null;
    discountAmount.value = 0.0;
    _calculateFinalAmount();
    Constant().showCommonSnackBar(message: "Coupon removed", isError: false);
  }

  postCartData1({String? productId, int? quantity}) {
    ApiClient().postRequest(
      url: ApiConstant.cartUrl,
      body: {
        ApiParams.product: productId,
        ApiParams.quantity: quantity,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = data as Map<String, dynamic>;
          Constant().showCommonSnackBar(message: "${response['message']}",isError: false);

          var updatedCartJson = response['data'];
          addCartList.value = CartItemModel.fromJson(updatedCartJson);

          print("Updated Cart ID: ${addCartList.value?.id}");
          print("New Quantity: ${addCartList.value?.quantity}");

          getCartData();
        },
        onErrorCallback: (error, statusCode) {
          Constant().showCommonSnackBar(message: error,isError: true);
        },
      ),
    );
  }

  postCartData({required String productId, int quantity = 1}) {
    if (productId.isEmpty) {
      print("Error: productId is empty");
      return;
    }

    loadingProductId.value = productId;
    isAddToCartLoading(true);
    ApiClient().postRequest(
      url: ApiConstant.cartUrl,
      body: {
        ApiParams.productId: productId,
        ApiParams.quantity: quantity,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = data as Map<String, dynamic>;
          Constant().showCommonSnackBar(message: "${response['message']}");
          // var updatedCartJson = response['data'];
          // addCartList.value = CartItemModel.fromJson(updatedCartJson);

          // print("Updated Cart ID: ${addCartList.value?.id}");
          // print("New Quantity: ${addCartList.value?.quantity}");
          getCartData();
          isAddToCartLoading(false);
          loadingProductId.value = '';
          Get.to(CartChecklistScreen());
        },
        onErrorCallback: (error, statusCode) {
          Constant().showCommonSnackBar(message:error,isError: true);
          isAddToCartLoading(false);
          loadingProductId.value = '';
        },
      ),
    );
  }

  putCartData(String cartId, String productId, int quantity) {
    loadingProductId.value = cartId;
    isPutCartLoading(true);
    ApiClient().putRequest(
      url: "${ApiConstant.cartUrl}/$cartId",
      body: {
        ApiParams.productId: productId,
        ApiParams.quantity: quantity,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = data as Map<String, dynamic>;
          // Constant().showCommonSnackBar(message: "${response['message']}");
          getCartData();
          isPutCartLoading(false);
          loadingProductId.value = '';
        },
        onErrorCallback: (error, statusCode) {
          Constant().showCommonSnackBar(message: error,isError: true);
          isPutCartLoading(false);
          loadingProductId.value = '';
        },
      ),
    );
  }

  // Method for increment operation
  incrementQuantity(String cartId, String productId, int currentQuantity) {
    loadingProductId.value = cartId;
    isPutCartLoading(true);
    ApiClient().putRequest(
      url: "${ApiConstant.cartUrl}/$cartId",
      body: {
        ApiParams.productId: productId,
        ApiParams.quantity: currentQuantity + 1,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = data as Map<String, dynamic>;
          Constant().showCommonSnackBar(message: "${response['message']}");
          getCartData();
          isPutCartLoading(false);
          loadingProductId.value = '';
        },
        onErrorCallback: (error, statusCode) {
          Constant().showCommonSnackBar(message: error,isError: true);
          isPutCartLoading(false);
          loadingProductId.value = '';
        },
      ),
    );
  }

  // Method for decrement operation
  decrementQuantity(String cartId, String productId, int currentQuantity) {
    if (currentQuantity > 1) {
      loadingProductId.value = cartId;
      isPutCartLoading(true);
      ApiClient().putRequest(
        url: "${ApiConstant.cartUrl}/$cartId",
        body: {
          ApiParams.productId: productId,
          ApiParams.quantity: currentQuantity - 1,
        },
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            final response = data as Map<String, dynamic>;
            Constant().showCommonSnackBar(message: "${response['message']}");
            getCartData();
            isPutCartLoading(false);
            loadingProductId.value = '';
          },
          onErrorCallback: (error, statusCode) {
            Constant().showCommonSnackBar(message: error,isError: true);
            isPutCartLoading(false);
            loadingProductId.value = '';
          },
        ),
      );
    } else {
      // If quantity is 1, delete the item
      deleteCartItem(cartId, productId, currentQuantity);
    }
  }

  deleteCartItem(String cartId, String productId, int quantity) {
    ApiClient().deleteRequestWithBody(
      url: "${ApiConstant.cartUrl}/$cartId",
      body: {
         ApiParams.productId: productId,
         ApiParams.quantity: quantity,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = data as Map<String, dynamic>;
          Constant().showCommonSnackBar(message: "${response['message']}");
          getCartData();
        },
        onErrorCallback: (error, statusCode) {
          Constant().showCommonSnackBar(message:error,isError: true);
        },
      ),
    );
  }

  clearCart(String productId, int quantity) {
    ApiClient().deleteRequestWithBody(
      url: "${ApiConstant.cartUrl}/${ApiParams.clear}",
      // url: "${ApiConstant.cartUrl}/clear",
      body: {
        ApiParams.productId: productId,
        ApiParams.quantity: quantity,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = data as Map<String, dynamic>;
          Constant().showCommonSnackBar(message: "${response['message']}");
          getCartData();
        },
        onErrorCallback: (error, statusCode) {
          Constant().showCommonSnackBar(message: error,isError: true);
        },
      ),
    );
  }

  /// Added 02/08/2025
  /// Rating FLow
  var ratings = <RatingModel>[].obs;
  var isRatingLoading = false.obs;

  void getRatings(String productId) {
    isRatingLoading(true);
    ApiClient().getRequest(
      url: "${ApiConstant.ratingUrl}/${ApiParams.product}/$productId",
      // url: "${ApiConstant.ratingUrl}/product/$productId",
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = GetRatingResponse.fromJson(data as Map<String, dynamic>);
          ratings.value = response.ratings;
          isRatingLoading(false);
        },
        onErrorCallback: (error, statusCode) {
          isRatingLoading(false);
          Constant().showCommonSnackBar(message: error, isError: true);
        },
      ),
    );
  }

  /// POST rating
  void postRating({
    required String productId,
    required String userId,
    required double rating,
    required String review,
  }) {
    ApiClient().postRequest(
      url: ApiConstant.ratingUrl,
      body: {
        ApiParams.productId: productId,
        ApiParams.userId: userId,
        ApiParams.rating: rating,
        ApiParams.review: review,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          Constant().showCommonSnackBar(message: "${(data as Map)['message']}");
          getRatings(productId);
        },
        onErrorCallback: (error, statusCode) {
          Constant().showCommonSnackBar(message:error, isError: true);
        },
      ),
    );
  }

  /// PUT update rating
  void updateRating({
    required String ratingId,
    required String productId,
    required String userId,
    required double rating,
    required String review,
  }) {
    ApiClient().putRequest(
      url: "${ApiConstant.ratingUrl}/$ratingId",
      body: {
        ApiParams.productId: productId,
        ApiParams.userId: userId,
        ApiParams.rating: rating,
        ApiParams.review: review,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          Constant().showCommonSnackBar(message: "${(data as Map)['message']}");
          getRatings(productId);
        },
        onErrorCallback: (error, statusCode) {
          Constant().showCommonSnackBar(message: error, isError: true);
        },
      ),
    );
  }

//   final ratingController = Get.put(RatingController());
//
// // Fetch ratings
//   ratingController.getRatings("683f17a5a50053b9e76ac135");
//
// // Add new rating
//   ratingController.postRating(
//   productId: "683f17a5a50053b9e76ac135",
//   userId: "6839fc1a8af0becef8850b5f",
//   rating: 4.6,
//   review: "Very Nice....",
//   );
//
// // Update rating
//   ratingController.updateRating(
//   ratingId: "688db4f4e30d11776076aa1e",
//   productId: "683f17a5a50053b9e76ac135",
//   userId: "6839fc1a8af0becef8850b5f",
//   rating: 4.0,
//   review: "Nice Product",
//   );
  /// Added 02/08/2025
  /// User Location
  var locationList = [].obs;
  var isLocationLoading = false.obs;

  void getUserLocations() {
    isLocationLoading(true);
    ApiClient().getRequest(
      url: ApiConstant.userLocationUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = data as Map<String, dynamic>;
          locationList.value = response['userLocations'] ?? [];
          isLocationLoading(false);
        },
        onErrorCallback: (error, statusCode) {
          isLocationLoading(false);
          Constant().showCommonSnackBar(message: error, isError: true);
        },
      ),
    );
  }

  // POST Add User Location
  void addUserLocation({required double latitude, required double longitude}) {
    ApiClient().postRequest(
      url: ApiConstant.userLocationUrl,
      body: {
        ApiParams.latitude: latitude,
        ApiParams.longitude: longitude,
      },
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final response = data as Map<String, dynamic>;
          String message = response['message'] ?? 'Location added';
          Constant().showCommonSnackBar(message: message);
          getUserLocations();
        },
        onErrorCallback: (error, statusCode) {
          Constant().showCommonSnackBar(message: error, isError: true);
        },
      ),
    );
  }

  // addUserLocation(latitude: lat, longitude: lng)

}

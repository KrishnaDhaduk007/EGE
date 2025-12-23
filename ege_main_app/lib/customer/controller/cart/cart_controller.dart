import 'dart:convert';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:get/get.dart';
import '../../../model/rating/rating_model.dart';
import '../../../utils/constant.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import '../../models/cart/get_cart_model.dart';

class CartController extends GetxController {
  var getCartList = <CartItemModel>[].obs;
  var addCartList = Rxn<CartItemModel>();
  var totalAmount = 0.0.obs;
  var isCartLoading = false.obs;
  var isAddToCartLoading = false.obs;
  var isPutCartLoading = false.obs;
  var loadingProductId = ''.obs;

  void getCartData() {
    isCartLoading(true);
    ApiClient().getRequest(
      url: ApiConstant.cartUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final cartResponse = GetCartModel.fromJson(data as Map<String, dynamic>);
          getCartList.value = cartResponse.cart;
          totalAmount.value = cartResponse.totalAmount.toDouble();
          isCartLoading(false);
        },
        onErrorCallback: (code, message) {
          isCartLoading(false);
        },
      ),
    );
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
          Constant().showCommonSnackBar(message: "${response['message']}");
          getCartData();
          print("object=====getcartdata ");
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

import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/models/review/co2_review_model.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:get/get.dart';

class CustomerReviewController extends GetxController {

  RxBool isSubmitCO2ReviewLoading = false.obs;
  RxBool isGetCO2ReviewsLoading = false.obs;
  RxBool isDeleteCO2ReviewLoading = false.obs;
  RxBool isUpdateCO2ReviewLoading = false.obs;
  RxBool isGetProductReviewsLoading = false.obs;
  RxBool isProductReviewsAscending = false.obs;
  RxBool isCO2ReviewsAscending = false.obs;
  
  Rx<CO2ReviewResponseModel?> co2ReviewsData = Rx<CO2ReviewResponseModel?>(null);
  Rx<CO2ReviewResponseModel?> productReviewsData = Rx<CO2ReviewResponseModel?>(null);
  RxList<CO2ReviewModel> co2ReviewsList = <CO2ReviewModel>[].obs;
  RxList<CO2ReviewModel> productReviewsList = <CO2ReviewModel>[].obs;

  void getCO2ReviewsByProduct({required String productId, String type = ApiParams.co2Review}) {
    if (type == ApiParams.co2Review) {
      isGetCO2ReviewsLoading(true);
      co2ReviewsList.value.clear();
    } else {
      isGetProductReviewsLoading(true);
      productReviewsList.value.clear();
    }
    
    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.getCO2ReviewsByProductUrl(productId, type),
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          final responseModel = CO2ReviewResponseModel.fromJson(data);
          final allReviews = responseModel.data ?? [];
          
          if (type == ApiParams.co2Review) {
            co2ReviewsList.value = allReviews.where((review) => review.type == ApiParams.co2Review).toList();
            co2ReviewsData.value = responseModel;
            _sortCO2Reviews();
            isGetCO2ReviewsLoading(false);
          } else {
            productReviewsList.value = allReviews.where((review) => review.type == ApiParams.review).toList();
            productReviewsData.value = responseModel;
            _sortProductReviews();
            isGetProductReviewsLoading(false);
          }
        },
        onErrorCallback: (error, code) {
          Constant().showCommonSnackBar(message: error, isError: true);
          print("error--> : ${error}");
          if (type == ApiParams.co2Review) {
            isGetCO2ReviewsLoading(false);
          } else {
            isGetProductReviewsLoading(false);
          }
        },
      ),
    );
  }

  void submitCO2Review({
    required double rating,
    required String review,
    required String productId,
    required String userId,
  }) {
    isSubmitCO2ReviewLoading(true);

    Map<String, dynamic> body = {
      ApiParams.rating: rating,
      ApiParams.review: review,
      ApiParams.productId: productId,
      ApiParams.userId: userId,
    };

    ApiClient().postRequest<Map<String, dynamic>>(
      url: ApiConstant.co2ReviewUrl,
      body: body,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          final responseMessage = data["message"] ?? AppTexts.cO2ReviewSubmittedSuccessfully;
          Constant().showCommonSnackBar(message: responseMessage);
          // print("CO2 Review API Success: $data");

          isSubmitCO2ReviewLoading(false);
          getCO2ReviewsByProduct(productId: productId);
        },
        onErrorCallback: (error, code) {
          Constant().showCommonSnackBar(message: error, isError: true);
          isSubmitCO2ReviewLoading(false);
        },
      ),
    );
  }

  void deleteCO2Review({
    required String reviewId,
    String? productId,
  }) {
    isDeleteCO2ReviewLoading(true);

    ApiClient().deleteRequest<Map<String, dynamic>>(
      url: ApiConstant.deleteCO2ReviewUrl(reviewId),
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          final responseMessage = data["message"] ?? AppTexts.cO2ReviewDeletedSuccessfully;
          Constant().showCommonSnackBar(message: responseMessage);
          // print("CO2 Review Delete API Success: $data");

          isDeleteCO2ReviewLoading(false);
          
          if (productId != null && productId.isNotEmpty) {
            getCO2ReviewsByProduct(productId: productId);
          }
        },
        onErrorCallback: (error, code) {
          Constant().showCommonSnackBar(message: error, isError: true);
          isDeleteCO2ReviewLoading(false);
        },
      ),
    );
  }

  void updateCO2Review({
    required String reviewId,
    required double rating,
    required String review,
    required String productId,
    required String userId,
  }) {
    isUpdateCO2ReviewLoading(true);

    Map<String, dynamic> body = {
      ApiParams.rating: rating,
      ApiParams.review: review,
      ApiParams.productId: productId,
      ApiParams.userId: userId,
    };

    ApiClient().putRequest<Map<String, dynamic>>(
      url: ApiConstant.updateCO2ReviewUrl(reviewId),
      body: body,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          final responseMessage = data["message"] ?? AppTexts.cO2ReviewUpdatedSuccessfully;
          Constant().showCommonSnackBar(message: responseMessage);
          // print("CO2 Review Update API Success: $data");

          isUpdateCO2ReviewLoading(false);
          getCO2ReviewsByProduct(productId: productId);
        },
        onErrorCallback: (error, code) {
          Constant().showCommonSnackBar(message: error, isError: true);
          isUpdateCO2ReviewLoading(false);
        },
      ),
    );
  }

  void productReviewsSort() {
    isProductReviewsAscending.value = !isProductReviewsAscending.value;
    _sortProductReviews();
  }

  void cO2ReviewsSort() {
    isCO2ReviewsAscending.value = !isCO2ReviewsAscending.value;
    _sortCO2Reviews();
  }

  void _sortProductReviews() {
    if (isProductReviewsAscending.value) {
      productReviewsList.sort((a, b) => a.rating.compareTo(b.rating));
    } else {
      productReviewsList.sort((a, b) => b.rating.compareTo(a.rating));
    }
    productReviewsList.refresh();
  }

  void _sortCO2Reviews() {
    if (isCO2ReviewsAscending.value) {
      co2ReviewsList.sort((a, b) => a.rating.compareTo(b.rating));
    } else {
      co2ReviewsList.sort((a, b) => b.rating.compareTo(a.rating));
    }
    co2ReviewsList.refresh();
  }
}
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/models/subscription/my_subscriptions_model.dart';
import 'package:ege_main_app/customer/models/subscription/subscribe_plan_request_model.dart';
import 'package:ege_main_app/customer/models/subscription/subscription_plans_model.dart';
import 'package:ege_main_app/customer/widgets/common_product_card_static.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/storage.dart';

class SubscriptionController extends GetxController {
  RxString selectedPlan = ''.obs;
  RxSet<String> selectedPlans = <String>{}.obs;
  RxBool subscriptionListCheck = false.obs;
  // RxBool planCheck = false.obs;
  var subscriptionPlansData = Rx<SubscriptionPlansModel?>(null);
  var subscriptionProductModel = Rx<SubscriptionProductModel?>(null);
  var allSubscriptionProducts = <SubscriptionProductModel>[].obs;
  var selectedPlanProducts = <SubscriptionProductModel>[].obs;
  var isSubscriptionPlansLoading = false.obs;
  var isSubscribeLoading = false.obs;
  var mySubscriptionsData = Rx<MySubscriptionsResponseModel?>(null);
  var isMySubscriptionsLoading = false.obs;
  var singleSubscriptionData = Rx<SingleSubscriptionModel?>(null);
  RxList<SingleSubscriptionModel> singleSubscriptionDataList = <SingleSubscriptionModel>[].obs;

  var isSingleSubscriptionLoading = false.obs;
  var isDeletingSubscription = false.obs;
  var isUpdatingSubscriptionDates = false.obs;
  var isPausingSubscription = false.obs;
  var isCancellingSubscription = false.obs;
  var isGridView = true.obs;
  var isSubscriptionDetailShow = false.obs;

@override
  void onInit() {
  final storedToken = GetStorageData().getStorage(GetStorageData.authToken);
  if(storedToken != null){
    getSubscriptionPlans();
  }

    super.onInit();
  }


  void addToFavorites(ProductStatic product) {
    print('Added ${product.name} to favorites');
  }

  void removeFromFavorites(ProductStatic product) {
    print('Removed ${product.name} from favorites');
  }

   getSubscriptionPlans({String? id}) {
    allSubscriptionProducts.value=[];
    isSubscriptionPlansLoading(true);
    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.subscriptionPlansUrl,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isSubscriptionPlansLoading(false);
          final parsedData = SubscriptionPlansModel.fromJson(data);
            subscriptionPlansData.value = parsedData;
            subscriptionPlansData.value?.subscriptionPlans?.forEach((element) {
              if(id == element.id){
                if (element.products != null && element.products!.isNotEmpty) {
                  allSubscriptionProducts.addAll(element.products!);
                }
              }
            });
        },
        onErrorCallback: (message, code) {
          isSubscriptionPlansLoading(false);
          Constant().showCommonSnackBar(message: message,isError: true);
        },
      ),
    );
  }
  SubscriptionPlanModel? getSelectedPlan(String planId) {
    return subscriptionPlansData.value?.subscriptionPlans
        ?.firstWhereOrNull((plan) => plan.id == planId);
  }

  List<SubscriptionProductModel> getProductsForPlan(String planName) {
    final plan = subscriptionPlansData.value?.subscriptionPlans?.firstWhere(
      (plan) => plan.name == planName,
      orElse: () => SubscriptionPlanModel(),
    );

    if (plan?.products != null && plan!.products!.isNotEmpty) {
      return plan.products!;
    }

    return [];
  }

  void setSelectedPlanProducts(String planName) {
    selectedPlanProducts.value = [];
    if (subscriptionPlansData.value?.subscriptionPlans != null) {
      final selectedPlan = subscriptionPlansData.value!.subscriptionPlans!.firstWhereOrNull(
        (plan) => plan.name == planName,
      );
      if (selectedPlan?.products != null) {
        selectedPlanProducts.value = selectedPlan!.products!;
      }
    }
  }

  void subscribePlan({
    required String subscriptionsId,
    required SubscribePlanRequestModel requestData,
  }) {
    isSubscribeLoading(true);

    ApiClient().postRequest(
      url: ApiConstant.subscribePlanUrl(subscriptionsId),
      body: requestData.toJson(),
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isSubscribeLoading(false);
          final responseMessage = (data as Map<String, dynamic>?)?["message"] ?? AppTexts.successfullySubscribedToPlan;
          Constant().showCommonSnackBar(message: responseMessage);
          getSubscriptionPlans();
        },
        onErrorCallback: (message, code) {
          isSubscribeLoading(false);
          Constant().showCommonSnackBar(message: message,isError: true);
        },
      ),
    );
  }

  void getMySubscriptions() {
    isMySubscriptionsLoading(true);

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.mySubscriptionsUrl,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isMySubscriptionsLoading(false);
          mySubscriptionsData.value = MySubscriptionsResponseModel.fromJson(data);
        },
        onErrorCallback: (message, code) {
          isMySubscriptionsLoading(false);
          Constant().showCommonSnackBar(message: message,isError: true);
        },
      ),
    );
  }

  void getSingleSubscriptionById({required String subscriptionId}) {
    isSingleSubscriptionLoading(true);

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.subscriptionByIdUrl(subscriptionId),
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isSingleSubscriptionLoading(false);
          singleSubscriptionData.value = SingleSubscriptionModel.fromJson(data);
          singleSubscriptionDataList.clear();
          if (singleSubscriptionData.value != null) {
            singleSubscriptionDataList.add(singleSubscriptionData.value!);
          }
        },
        onErrorCallback: (message, code) {
          isSingleSubscriptionLoading(false);
          Constant().showCommonSnackBar(message: message,isError: true);
        },
      ),
    );
  }

  void deleteSubscription(String subscriptionId) {
    isDeletingSubscription(true);

    ApiClient().deleteRequest(
      url: ApiConstant.subscriptionByIdUrl(subscriptionId),
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          String message = "";
          if (data is Map<String, dynamic> && data['message'] != null) {
            message = data['message'].toString();
          } else {
            message = AppTexts.subscriptionCancelledSuccessfully;
          }

          Get.back();
          Constant().showCommonSnackBar(message: message);
          getMySubscriptions();
          isDeletingSubscription(false);
        },
        onErrorCallback: (error, statusCode) {
          isDeletingSubscription(false);
          Constant().showCommonSnackBar(message: error.toString(), isError: true);
        },
      ),
    );
  }

  void updateSubscriptionDates({required String subscriptionId, required String startDate, required String endDate}) {
    isUpdatingSubscriptionDates(true);

    final requestBody = {
      ApiParams.startDate: startDate,
      ApiParams.endDate: endDate,
    };

    ApiClient().patchRequest(
      url: ApiConstant.updateSubscriptionDatesUrl(subscriptionId),
      body: requestBody,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isUpdatingSubscriptionDates(false);
          String message = "";
          if (data is Map<String, dynamic> && data['message'] != null) {
            message = data['message'].toString();
          } else {
            message = AppTexts.subscriptionDatesUpdatedSuccessfully;
          }

          Constant().showCommonSnackBar(message: message);
          getSingleSubscriptionById(subscriptionId: subscriptionId);
        },
        onErrorCallback: (error, statusCode) {
          isUpdatingSubscriptionDates(false);
          Constant().showCommonSnackBar(message: error.toString(), isError: true);
        },
      ),
    );
  }

  void pauseSubscription({required String subscriptionId, String? reason}) {
    isPausingSubscription(true);

    final requestBody = reason != null && reason.isNotEmpty
        ? {ApiParams.reason: reason}
        : <String, dynamic>{};

    ApiClient().patchRequest(
      url: ApiConstant.pauseSubscriptionUrl(subscriptionId),
      body: requestBody,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isPausingSubscription(false);
          String message = "";
          if (data is Map<String, dynamic> && data['message'] != null) {
            message = data['message'].toString();
          } else {
            message = AppTexts.subscriptionPausedSuccessfully;
          }

          Constant().showCommonSnackBar(message: message);
          getSingleSubscriptionById(subscriptionId: subscriptionId);
        },
        onErrorCallback: (error, statusCode) {
          isPausingSubscription(false);
          Constant().showCommonSnackBar(message: error.toString(), isError: true);
        },
      ),
    );
  }

  void cancelSubscription({required String subscriptionId}) {
    isCancellingSubscription(true);

    ApiClient().patchRequest(
      url: ApiConstant.cancelSubscriptionUrl(subscriptionId),
      body: <String, dynamic>{},
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          isCancellingSubscription(false);
          String message = "";
          if (data is Map<String, dynamic> && data['message'] != null) {
            message = data['message'].toString();
          } else {
            message = AppTexts.subscriptionCancelledSuccessfully;
          }

          Get.back();
          Constant().showCommonSnackBar(message: message);
        },
        onErrorCallback: (error, statusCode) {
          isCancellingSubscription(false);
          Constant().showCommonSnackBar(message: error.toString(), isError: true);
        },
      ),
    );
  }

  final List<Map<String, dynamic>> subscriptionPlans = [
    {
      'id': 'vitamin_a',
      'letter': 'A',
      'title': 'Vitamin A Deficiency',
      'purchased': '10k Purchased',
      'price': '₹22.00',
      'color': Color(0xFFFFE1E6),
      'textColor': Color(0xFFFF6B9D),
      'planStatus': "Cancel Plan",
    },
    {
      'id': 'vitamin_b',
      'letter': 'B',
      'title': 'Vitamin B Deficiency',
      'purchased': '10k Purchased',
      'price': '₹18.00',
      'color': Color(0xFFE1F3FF),
      'textColor': Color(0xFF4AC8FF),
      'planStatus': "Cancel Plan",
    },
    {
      'id': 'vitamin_c',
      'letter': 'C',
      'title': 'Vitamin C Deficiency',
      'purchased': '10k Purchased',
      'price': '₹28.00',
      'color': Color(0xFFFFE8D1),
      'textColor': Color(0xFFFF8C42),
      'planStatus': "Pause Plan",
    },
    {
      'id': 'vitamin_e',
      'letter': 'E',
      'title': 'Vitamin E Deficiency',
      'purchased': '10k Purchased',
      'price': '₹25.50',
      'color': Color(0xFFFFE1FF),
      'textColor': Color(0xFFFF6BFF),
      'planStatus': "Cancel Plan",
    },
    {
      'id': 'vitamin_e',
      'letter': 'P',
      'title': 'Vitamin E Deficiency',
      'price': '₹25.50',
      'purchased': '10k Purchased',
      'color': Color(0xFFFFF3E8),
      'textColor': Color(0xFFE6B17C),
      'planStatus': "Pause Plan",
    },
    {
      'id': 'vitamin_e',
      'letter': 'Cl',
      'title': 'Vitamin E Deficiency',
      'purchased': '10k Purchased',
      'price': '₹25.50',
      'color': Color(0xFFDDFFE7),
      'textColor': Color(0xFF7EEB9F),
      'planStatus': "Pause Plan",
    },];

  RxList<ProductStatic> subscriptionVitaminsPlans = <ProductStatic>[
    ProductStatic(
      name: "Carrots",
      price: 6.24,
      originalPrice: 6.24,
      quantitySold: "300kg sold",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQLex9eYC6TWsKCVJxe_Z1G0I8UT5S9Mfhblw&s",
      isLowCarbon: true,
      isNetworkImage: true,
    ),
    ProductStatic(
      name: "Celery",
      price: 18.10,
      originalPrice: 18.10,
      quantitySold: "100kg sold",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSkKRjWZsr6qiIXeWtKh5b7U1v-EJsHPJ3JuQ&s",
      isLowCarbon: false,
      isNetworkImage: true,
    ),
    ProductStatic(
      name: "Curry Leaves",
      price: 7.00,
      originalPrice: 7.00,
      quantitySold: "220kg sold",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQpKWAUVUoOErMMHuqvSIKTwobLbPydPGMEwg&s",
      isLowCarbon: true,
      isNetworkImage: true,

    ),
    ProductStatic(
      name: "Indian Marrow",
      price: 4.25,
      originalPrice: 4.25,
      quantitySold: "150kg sold",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXxsXtDuZEoPBdOA_fVw5RLYJahF87iy6W3A&s",
      isLowCarbon: false,
      isNetworkImage: true,

    ),
  ].obs;

  Color getPlanTextColor(int index) {
    final textColors = [
      Color(0xFFFF6B9D),
      Color(0xFF4AC8FF),
      Color(0xFFFF8C42),
      Color(0xFFFF6BFF),
      Color(0xFFE6B17C),
      Color(0xFF7EEB9F),
    ];
    return textColors[index % textColors.length];
  }

  Color getPlanColor(int index) {
    final colors = [
      Color(0xFFFFE1E6),
      Color(0xFFE1F3FF),
      Color(0xFFFFE8D1),
      Color(0xFFFFE1FF),
      Color(0xFFFFF3E8),
      Color(0xFFDDFFE7),
    ];
    return colors[index % colors.length];
  }

  String getPlanLetter(int index) {
    final letters = ['A', 'B', 'C', 'E', 'P', 'Cl'];
    return letters[index % letters.length];
  }

}


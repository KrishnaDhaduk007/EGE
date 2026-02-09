import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/customer/models/subscription/my_subscriptions_model.dart';
import 'package:ege_main_app/customer/models/subscription/subscribe_plan_request_model.dart';
import 'package:ege_main_app/customer/models/subscription/subscription_plans_model.dart';
import 'package:ege_main_app/customer/widgets/common_product_card_static.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class SubscriptionController extends GetxController {
  RxString selectedPlan = ''.obs;
  RxSet<String> selectedPlans = <String>{}.obs;

  RxBool subscriptionListCheck = false.obs;

  RxBool planCheck = false.obs;

  /// API related variables
  var subscriptionPlansData = Rx<SubscriptionPlansModel?>(null);
  var subscriptionProductModel = Rx<SubscriptionProductModel?>(null);
  var allSubscriptionProducts = <SubscriptionProductModel>[].obs;
  var isSubscriptionPlansLoading = false.obs;
  var isSubscribeLoading = false.obs;
  var mySubscriptionsData = Rx<MySubscriptionsResponseModel?>(null);
  var isMySubscriptionsLoading = false.obs;
  var singleSubscriptionData = Rx<SingleSubscriptionModel?>(null);
  var isSingleSubscriptionLoading = false.obs;
  var isDeletingSubscription = false.obs;

@override
  void onInit() {
    getSubscriptionPlans();
    super.onInit();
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

  void addToFavorites(ProductStatic product) {
    print('Added ${product.name} to favorites');
  }

  void removeFromFavorites(ProductStatic product) {
    print('Removed ${product.name} from favorites');
  }

  /// Get Subscription Plans API
  void getSubscriptionPlans() {
    allSubscriptionProducts.value=[];
    isSubscriptionPlansLoading(true);
    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.subscriptionPlansUrl,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isSubscriptionPlansLoading(false);
          try {
            final parsedData = SubscriptionPlansModel.fromJson(data);
            subscriptionPlansData.value = parsedData;
            subscriptionPlansData.value?.subscriptionPlans?.forEach((element) {
              if (element.products != null && element.products!.isNotEmpty) {
                allSubscriptionProducts.addAll(element.products!);
              }
            });
            if (allSubscriptionProducts.isNotEmpty) {
              subscriptionProductModel.value = allSubscriptionProducts.first;
            }
          } catch (e) {
            print("Error during parsing: $e");
            print("Stack trace: ${StackTrace.current}");
          }
        },
        onErrorCallback: (message, code) {
          isSubscriptionPlansLoading(false);
          Constant().showCommonSnackBar(message: message);
        },
      ),
    );
  }

  /// Subscribe to Plan API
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
          Get.back();
        },
        onErrorCallback: (message, code) {
          isSubscribeLoading(false);
          Constant().showCommonSnackBar(message: message);
        },
      ),
    );
  }

  /// Get My Subscriptions API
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
          Constant().showCommonSnackBar(message: message);
        },
      ),
    );
  }

  /// Get Subscription By ID API
  void getSubscriptionById({required String subscriptionId}) {
    isSingleSubscriptionLoading(true);

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.subscriptionByIdUrl(subscriptionId),
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isSingleSubscriptionLoading(false);
          singleSubscriptionData.value = SingleSubscriptionModel.fromJson(data);
        },
        onErrorCallback: (message, code) {
          isSingleSubscriptionLoading(false);
          Constant().showCommonSnackBar(message: message);
        },
      ),
    );
  }

}
// Obx(() {
//   final plans = subscriptionController.subscriptionVitaminsPlans;
//   return isMobile
//       ? Column(
//     children: List.generate(plans.length, (index) {
//       final plan = plans[index];
//       final isSelected = subscriptionController.selectedVitaminsPlans.contains(plan['id']);
//       return Padding(
//         padding: EdgeInsets.symmetric(vertical: 10.h),
//         child: _buildSubscriptionVitaminsCard(
//           price: plan['price'],
//           bgColor: plan['color'],
//           title: plan['title'],
//           textColor: plan['textColor'],
//           isFavorite: isSelected,
//           onFavoriteTap: () {
//             if (isSelected) {
//               subscriptionController.selectedVitaminsPlans.remove(plan['id']);
//             } else {
//               subscriptionController.selectedVitaminsPlans.add(plan['id']);
//             }
//           },
//         ),
//       );
//     }),
//   )
//       : Row(
//     children: List.generate(plans.length, (index) {
//       final plan = plans[index];
//       final isSelected = subscriptionController.selectedVitaminsPlans.contains(plan['id']);
//       return Expanded(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 6.w),
//           child: _buildSubscriptionVitaminsCard(
//             price: plan['price'],
//             bgColor: plan['color'],
//             title: plan['title'],
//             textColor: plan['textColor'],
//             isFavorite: isSelected,
//             onFavoriteTap: () {
//               if (isSelected) {
//                 subscriptionController.selectedVitaminsPlans.remove(plan['id']);
//               } else {
//                 subscriptionController.selectedVitaminsPlans.add(plan['id']);
//               }
//             },
//           ),
//         ),
//       );
//     }),
//   );
// }),

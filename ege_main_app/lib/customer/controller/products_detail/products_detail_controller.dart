import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/customer/models/home/get_all_product_model.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ProductsDetailController extends GetxController {
  final PageController pageController = PageController();
  RxInt currentPage = 0.obs;
  RxBool isProductDetailsLoading = false.obs;
  Rxn<GetAllProductModel> getIdByProductData = Rxn<GetAllProductModel>();
  RxBool isNotifyLoading = false.obs;
  RxString notifyLoadingProductId = ''.obs;
  RxDouble rating2 = 4.5.obs;
  RxBool isStar = false.obs;


  void getProductById(String productId) {
    isProductDetailsLoading(true);
    ApiClient().getRequest(
      url: '${ApiConstant.productsUrl}/$productId',
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          if (data is Map<String, dynamic>) {
            getIdByProductData.value = GetAllProductModel.fromJson(data);
            print('getIdByProductData ${getIdByProductData.value}');
            print('getIdByProductDatacccc ${getIdByProductData}');
          } else {
            print('Unexpected data format');
          }
          isProductDetailsLoading(false);
        },
        onErrorCallback: (code, message) {
          isProductDetailsLoading(false);
        },
      ),
    );
  }

  void customerNotifyMe({String? productId}) {
    final product = getIdByProductData.value;

    final String? id = product?.id ?? productId;

    if (id == null) { return; }

    // if (product?.id == null) {
    //   return;
    // }

    notifyLoadingProductId.value = id;
    isNotifyLoading(true);
    ApiClient().postRequest(
      url: ApiConstant.productNotifyUrl(id),
      // url: ApiConstant.productNotifyUrl(product!.id!),
      body: {},
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          notifyLoadingProductId.value = '';
          isNotifyLoading(false);
          if (data is Map<String, dynamic> && data['message'] != null) {
            Constant().showCommonSnackBar(message: data['message'], isError: false);
          } else {
            Constant().showCommonSnackBar(message: AppTexts.productNotificationSentSuccessfully, isError: false);
          }
        },
        onErrorCallback: (message, code) {
          notifyLoadingProductId.value = '';
          isNotifyLoading(false);
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }
}

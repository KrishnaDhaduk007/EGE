import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../api_service/api_client.dart';
import '../../../api_service/api_const.dart';
import '../../../api_service/api_listener.dart';
import '../../models/home/get_all_product_model.dart';

class ProductsDetailController extends GetxController {
  RxBool isFavorite = false.obs;
  final PageController pageController = PageController();
  RxInt currentPage = 0.obs;
  RxBool isProductDetailsLoading = false.obs;
  Rxn<GetAllProductModel> getIdByProductData = Rxn<GetAllProductModel>();

  RxDouble rating2 = 4.5.obs;
  RxBool isStar = false.obs;

  // final List<String> imageUrls = [
  //   'https://images.unsplash.com/photo-1518977676601-b53f82aba655?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80',
  //   'https://images.unsplash.com/photo-1542838132-92c53300491e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1974&q=80',
  //   'https://images.unsplash.com/photo-1581349485608-9469926a8e5e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1964&q=80',
  // ];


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
}

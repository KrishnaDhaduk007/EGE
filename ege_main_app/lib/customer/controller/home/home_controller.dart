import 'dart:async';
import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/customer/widgets/common_product_card_static.dart';
import 'package:ege_main_app/customer/widgets/recommended_product_card.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../models/home/category_model.dart';
import '../../models/home/get_all_product_model.dart';
// getCategoryById(String categoryId) {
//   isLoading(true);
//
//   String url = "${ApiConstant.categoryUrl}/$categoryId";
//
//   ApiClient().getRequest(
//     url: url,
//     listener: CommonApiResponseListener(
//       onSuccessCallback: (data) {
//         print("GET by ID Success: $data");
//
//         CategoryModel category = CategoryModel.fromJson(data);
//
//         isLoading(false);
//       },
//       onErrorCallback: (statusCode, message) {
//         print("GET by ID Error: $statusCode, $message");
//         isLoading(false);
//       },
//     ),
//   );
// }

class HomeController extends GetxController {
  late Timer timer;
  RxString currentTime = ''.obs;
  RxList<CategoryModel> categoryList = <CategoryModel>[].obs;
  RxList<GetAllProductModel> productList = <GetAllProductModel>[].obs;
  RxBool isLoading = false.obs;
  RxBool isProductLoading = false.obs;
  var selectedCategoryId = ''.obs;
  var selectedCategoryName = ''.obs;

  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  void updateTime() {
    final now = DateTime.now();
    currentTime.value = DateFormat('HH:mm:ss').format(now);
  }

  @override
  void onInit() {
    super.onInit();
    initData();
  }

  initData() {
    getAllCategory();
    getAllProductList();
  }

  getAllCategory() {
    isLoading(true);
    categoryList = <CategoryModel>[].obs;
    ApiClient().getRequest(
        url: ApiConstant.categoryUrl,
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            print("Success: $data");

            categoryList.value = (data as List).map((element) {
                return CategoryModel.fromJson(element);
              }).toList();
            print("object====${categoryList}");

            if (categoryList.isNotEmpty) {
              selectedCategoryName.value = categoryList.first.name ?? '';
            }

            isLoading(false);
          },
          onErrorCallback: (message, statusCode) {
            isLoading(false);
          },
        ));
  }

  postToCategory(String categoryId, Map<String, dynamic> body) {
    isLoading(true);

    String url = "${ApiConstant.categoryUrl}/$categoryId";

    ApiClient().postRequest(
      url: url,
      body: body,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          print("POST Success: $data");
          isLoading(false);
        },
        onErrorCallback: (statusCode, message) {
          print("POST Error: $statusCode, $message");
          isLoading(false);
        },
      ),
    );
  }

  getAllProductList() {
    isProductLoading(true);
    ApiClient().getRequest(
        url: ApiConstant.productsUrl,
        listener: CommonApiResponseListener(
          onSuccessCallback: (data) {
            productList.value = (data as List).map(
                  (element) {
                return GetAllProductModel.fromJson(element);
              },
            ).toList();
            isProductLoading(false);
          },
          onErrorCallback: (message, statusCode) {
            isProductLoading(false);
          },
        ));
  }

  List<ProductStatic> flashSaleProducts = [
    ProductStatic(
      name: "Tomato",
      price: 8.00,
      originalPrice: 9.00,
      quantitySold: "200kg sold",
      imageUrl: "tomato.png",
      isLowCarbon: true,
    ),
    ProductStatic(
      name: "Chilli",
      price: 10.00,
      originalPrice: 13.00,
      quantitySold: "1400kg sold",
      imageUrl: "chilli.png",
      isLowCarbon: true,
    ),
    ProductStatic(
      name: "Onion",
      price: 6.00,
      originalPrice: 8.00,
      quantitySold: "500kg sold",
      imageUrl: "onion.png",
      isLowCarbon: true,
    ),
    ProductStatic(
      name: "Tomato",
      price: 8.00,
      originalPrice: 9.00,
      quantitySold: "200kg sold",
      imageUrl: "tomato.png",
      isLowCarbon: true,
    ),
    ProductStatic(
      name: "Chilli",
      price: 10.00,
      originalPrice: 13.00,
      quantitySold: "1400kg sold",
      imageUrl: "chilli.png",
      isLowCarbon: true,
    ),
    ProductStatic(
      name: "Onion",
      price: 6.00,
      originalPrice: 8.00,
      quantitySold: "500kg sold",
      imageUrl: "onion.png",
      isLowCarbon: true,
    ),
    ProductStatic(
      name: "Tomato",
      price: 8.00,
      originalPrice: 9.00,
      quantitySold: "200kg sold",
      imageUrl: "tomato.png",
      isLowCarbon: true,
    ),
    ProductStatic(
      name: "Chilli",
      price: 10.00,
      originalPrice: 13.00,
      quantitySold: "1400kg sold",
      imageUrl: "chilli.png",
      isLowCarbon: true,
    ),
    ProductStatic(
      name: "Onion",
      price: 6.00,
      originalPrice: 8.00,
      quantitySold: "500kg sold",
      imageUrl: "onion.png",
      isLowCarbon: true,
    ),
  ];

  List<Map<String, dynamic>> socialIcons = [
    {
      "asset": ImagePath.facebook,
      "padding": 19.r,
      "url": "https://www.facebook.com"
    },
    {"asset": ImagePath.twitter, "padding": 17.r, "url": "https://www.twitter.com"},
    {
      "asset": ImagePath.instagram,
      "padding": 15.r,
      "height": 22.0,
      "url": "https://www.instagram.com"
    },
    {"asset": "dribble.svg", "padding": 15.r, "url": "https://dribbble.com"},
  ];

  final List<Map<String, dynamic>> categories = [
    {"icon": "sprouts.svg", "label": "Sprouts"},
    {"icon": "veggies.svg", "label": "Veggies"},
    {"icon": "fruits.svg", "label": "Fruits"},
    {"icon": "herbs.svg", "label": "Herbs"},
    {"icon": "herbs.svg", "label": "Herbs"},
    {"icon": "herbs.svg", "label": "Herbs"},
    {"icon": "sprouts.svg", "label": "Sprouts"},
  ];

  List<RecommendedProduct> products = [
    RecommendedProduct(
      name: 'Carrots',
      price: 6.24,
      unit: 'per kg',
      rating: 4.2,
      image: '🥕',
      isFavorite: true,
    ),
    RecommendedProduct(
      name: 'Celery',
      price: 18.10,
      unit: 'per kg',
      rating: 4.5,
      image: '🥬',
      isFavorite: false,
    ),
    RecommendedProduct(
      name: 'Broccoli',
      price: 12.50,
      unit: 'per kg',
      rating: 4.3,
      image: '🥦',
      isFavorite: false,
    ),
    RecommendedProduct(
      name: 'Spinach',
      price: 8.75,
      unit: 'per kg',
      rating: 4.1,
      image: '🥬',
      isFavorite: true,
    ),
    RecommendedProduct(
      name: 'Broccoli',
      price: 12.50,
      unit: 'per kg',
      rating: 4.3,
      image: '🥦',
      isFavorite: false,
    ),
    RecommendedProduct(
      name: 'Spinach',
      price: 8.75,
      unit: 'per kg',
      rating: 4.1,
      image: '🥬',
      isFavorite: true,
    ),
  ];

  void addToFavorites(ProductStatic product) {
    print('Added ${product.name} to favorites');
  }

  void removeFromFavorites(ProductStatic product) {
    print('Removed ${product.name} from favorites');
  }

  final List<Map<String, String>> categoriesSection = [
    {'label': 'Sprouts',},
    {'label': 'Veggies',},
    {'label': 'Fruits',},
    {'label': 'Herbs',},
    {'label': 'Grains',},
    {'label': 'Nuts',},
    {'label': 'Legumes',},
  ];

  final List<Map<String, dynamic>> productsSection = [
    {
      'name': 'Carrots',
      'price': '\$6.24 per kg',
      'image': 'assets/carrots.jpg',
      'rating': 4.8,
      'lowCarbon': true,
    },
    {
      'name': 'Celery',
      'price': '\$18.10 per kg',
      'image': 'assets/celery.jpg',
      'rating': 4.8,
      'lowCarbon': false,
    },
    {
      'name': 'Curry Leaves',
      'price': '\$7.00 per kg',
      'image': 'assets/curry_leaves.jpg',
      'rating': 4.8,
      'lowCarbon': true,
    },
    {
      'name': 'Indian Marrow',
      'price': '\$4.25 per kg',
      'image': 'assets/indian_marrow.jpg',
      'rating': 4.8,
      'lowCarbon': false,
    },
  ];
}

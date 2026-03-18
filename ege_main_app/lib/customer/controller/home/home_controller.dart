import 'dart:async';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/widgets/common_product_card_static.dart';
import 'package:ege_main_app/customer/widgets/recommended_product_card.dart';
import 'package:ege_main_app/customer/controller/speech/speech_controller.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../utils/storage.dart';
import '../../models/home/category_model.dart';
import '../../models/home/get_all_product_model.dart';
import '../../models/home/banner_model.dart';

class HomeController extends GetxController {
  late Timer timer;
  RxString currentTime = ''.obs;
  RxList<CategoryModel> categoryList = <CategoryModel>[].obs;
  RxList<GetAllProductModel> productList = <GetAllProductModel>[].obs;
  RxBool isLoading = false.obs;
  RxBool isProductLoading = false.obs;
  var selectedCategoryId = ''.obs;
  var selectedCategoryName = ''.obs;

  RxBool isBannersLoading = false.obs;
  RxList<ProductBannerModel> productBannersList = <ProductBannerModel>[].obs;
  BannerResponseModel? bannersResponse;

  late PageController topBannerController;
  late PageController middleBannerController;
  Timer? bannerTimer;
  RxInt currentBannerIndex = 0.obs;
  RxBool rxValue = false.obs;

  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  RxString searchQuery = ''.obs;
  RxString searchText = ''.obs;

  final SpeechController speechController = Get.put(SpeechController());

  void updateTime() {
    final now = DateTime.now();
    currentTime.value = DateFormat('HH:mm:ss').format(now);
  }


  void onSearchChanged(String query) {
    searchQuery.value = query.toLowerCase().trim();
    searchText.value = query;
  }

  void clearSearch() {
    searchController.clear();
    searchText.value = '';
    onSearchChanged('');
    searchFocusNode.unfocus();
  }

  void startVoiceSearch() {
    speechController.setCallbacks(
      onFinalResult: (result) {
        searchController.text = result;
        searchText.value = result;
        onSearchChanged(result);
      },
    );
    
    searchFocusNode.unfocus();
    
    if (speechController.isListening.value) {
      speechController.stopVoiceSearch();
    } else {
      speechController.startVoiceSearch();
    }
  }

  bool matchesSearch(String? itemName) {
    if (searchQuery.value.isEmpty) return true;
    if (itemName == null || itemName.isEmpty) return false;
    return itemName.toLowerCase().contains(searchQuery.value);
  }

  List<GetAllProductModel> getFilteredBestSellers() {
    return bestSellersList.where((product) => matchesSearch(product.name)).toList();
  }

  List<GetAllProductModel> getFilteredFlashSale() {
    return flashSaleList.where((product) => matchesSearch(product.name)).toList();
  }

  @override
  void onInit() {
    super.onInit();
    topBannerController = PageController();
    middleBannerController = PageController();
    startBannerAnimation();
    initData();
  }

  @override
  void onClose() {
    timer.cancel();
    bannerTimer?.cancel();
    topBannerController.dispose();
    middleBannerController.dispose();
    super.onClose();
  }

  void startBannerAnimation() {
    bannerTimer = Timer.periodic(
      const Duration(seconds: 3),
      (timer) {
        if (productBannersList.isEmpty) return;

        if (currentBannerIndex.value < productBannersList.length - 1) {
          currentBannerIndex.value++;
        } else {
          currentBannerIndex.value = 0;
        }

        if (topBannerController.hasClients) {
          topBannerController.animateToPage(
            currentBannerIndex.value,
            duration: const Duration(milliseconds: 1500),
            curve: Curves.easeInOut,
          );
        }

        if (middleBannerController.hasClients) {
          middleBannerController.animateToPage(
            currentBannerIndex.value,
            duration: const Duration(milliseconds: 1500),
            curve: Curves.easeInOut,
          );
        }
      },
    );
  }

  initData() {
    getAllCategory();
    getAllProductList();

    getBestSellers();
    getFlashSale();
    final storedToken = GetStorageData().getStorage(GetStorageData.authToken);
    if(storedToken != null){
      getProductBanners();
    }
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
          isLoading(false);
        },
        onErrorCallback: (statusCode, message) {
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
            productList.value = (data as List).map((element) {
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
      "asset": ImagePath.facebookSvg,
      "padding": 19.r,
      "url": "https://www.facebook.com"
    },
    {"asset": ImagePath.twitterSvg, "padding": 17.r, "url": "https://www.twitter.com"},
    {
      "asset": ImagePath.instagramSvg,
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
      'price': '₹6.24 per kg',
      'image': 'assets/carrots.jpg',
      'rating': 4.8,
      'lowCarbon': true,
    },
    {
      'name': 'Celery',
      'price': '₹18.10 per kg',
      'image': 'assets/celery.jpg',
      'rating': 4.8,
      'lowCarbon': false,
    },
    {
      'name': 'Curry Leaves',
      'price': '₹7.00 per kg',
      'image': 'assets/curry_leaves.jpg',
      'rating': 4.8,
      'lowCarbon': true,
    },
    {
      'name': 'Indian Marrow',
      'price': '₹4.25 per kg',
      'image': 'assets/indian_marrow.jpg',
      'rating': 4.8,
      'lowCarbon': false,
    },
  ];

  void getProductBanners() {
    isBannersLoading(true);
    productBannersList.clear();

    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.banners,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          bannersResponse = BannerResponseModel.fromJson(data);
          if (bannersResponse?.banners != null) {
            productBannersList.value = bannersResponse!.banners!;
          }
          isBannersLoading(false);
          print("Banners Success: Found ${productBannersList.length} banners");
        },
        onErrorCallback: (message, statusCode) {
          print("Banners Error: $message ($statusCode)");
          isBannersLoading(false);
        },
      ),
    );
  }

  RxBool isBestSellersLoading = false.obs;
  RxBool showAllBestSellers = false.obs;
  RxList<GetAllProductModel> bestSellersList = <GetAllProductModel>[].obs;

  RxBool isFlashSaleLoading = false.obs;
  RxBool showAllFlashSale = false.obs;
  RxList<GetAllProductModel> flashSaleList = <GetAllProductModel>[].obs;
  RxList<GetAllProductModel> allFlashSaleList = <GetAllProductModel>[].obs;
  RxString selectedCategory = "".obs;

  RxDouble minPrice = 0.0.obs;
  RxDouble maxPrice = 1000.0.obs;

  RxList<String> selectedWeights = <String>[].obs;


  void setPriceFilter(double min, double max) {
    minPrice.value = min;
    maxPrice.value = max;
    applyFilters();
  }

  void setWeightFilter(List<String> weights) {
    selectedWeights.value = weights;
    applyFilters();
  }

  Map<String, String> categoryMap = {
    "Fresh Vegetables": "Vegetables",
    "Fresh Fruits": "Fruits",
    "Mangoes & Melons": "Fruits",
  };
  void applyFilters() {
    String apiCategory =
        categoryMap[selectedCategory.value] ?? selectedCategory.value;

    final filtered = allFlashSaleList.where((product) {

      double price = product.displayPrice ?? product.pricePerKg ?? 0;

      bool priceMatch =
          price >= minPrice.value && price <= maxPrice.value;

      bool weightMatch = selectedWeights.isEmpty
          ? true
          : selectedWeights.any((w) =>
      product.weight!
          .toLowerCase()
          .replaceAll(" ", "") ==
          w.toLowerCase().replaceAll(" ", ""));
      bool categoryMatch = selectedCategory.value.isEmpty
          ? true
          : product.category?.name == apiCategory;


      return priceMatch && weightMatch && categoryMatch;

    }).toList();

    flashSaleList.value = filtered;
  }
  void setCategoryFilter(String category) {
    selectedCategory.value = category;
    applyFilters();
  }

  void clearFilters() {
    selectedCategory.value = "";
    selectedWeights.clear();
    minPrice.value = 0;
    maxPrice.value = 1000;
    flashSaleList.value = allFlashSaleList;
  }
  void getBestSellers() {
    isBestSellersLoading(true);
    bestSellersList.clear();

    String bestSellersUrl = "${ApiConstant.productsUrl}?${ApiParams.type}=${ApiParams.bestSeller}";
    
    ApiClient().getRequest(
      url: bestSellersUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          bestSellersList.value = (data as List).map((element) {
              return GetAllProductModel.fromJson(element);
            }).toList();
          isBestSellersLoading(false);
          print("Best Sellers Success: Found ${bestSellersList.length} products");
        },
        onErrorCallback: (message, statusCode) {
          print("Best Sellers Error: $message ($statusCode)");
          isBestSellersLoading(false);
        },
      ),
    );
  }

  void getFlashSale() {
    isFlashSaleLoading(true);
    flashSaleList.clear();
    allFlashSaleList.clear();

    String flashSaleUrl = "${ApiConstant.productsUrl}?${ApiParams.type}=${ApiParams.flashSale}";
    
    ApiClient().getRequest(
      url: flashSaleUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          flashSaleList.value = (data as List).map((element) {
              return GetAllProductModel.fromJson(element);
            }).toList();
          isFlashSaleLoading(false);
          allFlashSaleList.value = (data as List)
              .map((e) => GetAllProductModel.fromJson(e))
              .toList();

          flashSaleList.value = allFlashSaleList;

          print("Flash Sale Success: Found ${flashSaleList.length} products");
        },
        onErrorCallback: (message, statusCode) {
          print("Flash Sale Error: $message ($statusCode)");
          isFlashSaleLoading(false);
        },
      ),
    );
  }
}

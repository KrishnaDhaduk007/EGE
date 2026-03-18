import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/models/search/product_search_model.dart';
import 'package:ege_main_app/customer/web/screen/wishlist/customer_web_wishlist_screen.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/customer_web_home_screen.dart';
import 'package:get/get.dart';

import '../../../../utils/storage.dart';
import '../../../web/screen/order/customer_web_order_screen.dart';
import '../../../web/screen/profile/customer_web_profile_screen.dart';
import '../../../web/screen/subscription/customer_web_subscription_screen.dart';
import '../../screens/screens/store/c_web_store_screen.dart';

class CWebHomeController extends GetxController {
  var isDropdownOpen = false.obs;
  var cartCount = 2.obs;
  var notificationCount = 5.obs;
  var selectedNavItemsIndex = 0.obs;
  final products = <Map<String, String>>[].obs;
  final favorites = <String>{}.obs;
  bool isFavorite(String name) => favorites.contains(name);

  var selectRecommendationsIndex = 0.obs;
  var selectedProductType = ''.obs;
  RxList<SearchProductData> productTypeList = <SearchProductData>[].obs;
  RxBool isProductTypeLoading = false.obs;

  final List<String> deliveryHeaderList = ["Product Recommendations", "Special Today", "Best Sellers"];
  
  final Map<int, String> tabToTypeMap = {
    0: 'recommended',
    1: 'special_today', 
    2: 'best_seller'
  };

  void selectItem(int index) {
    selectRecommendationsIndex.value = index;
    final apiType = tabToTypeMap[index] ?? 'recommended';
    selectProductType(apiType);
    print("index=====$index");
  }

  final selectedIndex = 0.obs;
  void toggleFavorite(String name) {
    if (favorites.contains(name)) {
      favorites.remove(name);
    } else {
      favorites.add(name);
    }
  }
  final List<String> navItems = [
    'Home',
    'Store',
    'Seasonal',
    'Subscription',
    'FAQs',
    'Contact',
  ];
  final List<int> pageList = [
    1,2,3,4,5,6,
  ];

  var isLoggedIn = false.obs;

  void setLoginStatus(bool status) {
    isLoggedIn.value = status;
  }

  void checkAuthStatus() {
    final storedToken = GetStorageData().getStorage(GetStorageData.authToken);
    isLoggedIn.value = storedToken != null && storedToken.toString().isNotEmpty;
  }

  @override
  void onInit() {
    super.onInit();
    checkAuthStatus();
    loadProducts();
    selectProductType('recommended');
  }

  void toggleDropdown() {
    isDropdownOpen.value = !isDropdownOpen.value;
  }

  void changeNavIndex(int index) {
    selectedNavItemsIndex.value = index;

    switch (index) {
      case 0:
        Get.to(() => CustomerWebHomeScreen());
        break;

      case 1:
        Get.to(() => CWebStoreScreen());
        break;

      case 2:
        Get.to(() => CustomerWebWishlistScreen());
        break;

      case 3:
        Get.to(() => CustomerWebSubscriptionScreen());
        break;

      case 4:
        Get.to(() => CustomerWebProfileScreen());
        break;
      case 5:
        Get.to(() => CustomerWebMyOrderScreen());
        break;
    }
  }

  void increaseCart() {
    cartCount.value++;
  }

  void increaseNotification() {
    notificationCount.value++;
  }

  void selectProductType(String type) {
    selectedProductType.value = type;
    getProductsByType(type);
  }

  void getProductsByType(String type) {
    isProductTypeLoading(true);
    productTypeList.clear();

    Map<String, dynamic> queryParams = {
      'type': type,
    };

    ApiClient().getRequest<Map<String, dynamic>>(
      url: "${ApiConstant.productsUrl}/${ApiParams.search}",
      queryParams: queryParams,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          productTypeList.value = (data['data'] as List).map((element) {
            return SearchProductData.fromJson(element);
          }).toList();
          isProductTypeLoading(false);
          print("Products Success ($type): Found ${productTypeList.length} products");
        },
        onErrorCallback: (message, statusCode) {
          print("Products Error ($type): $message ($statusCode)");
          isProductTypeLoading(false);
        },
      ),
    );
  }

  void loadProducts() {
    products.value = [
      {
        "name": "Tomato",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹48",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Carrots",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹120",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Celery",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹170",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Curry leaves",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹122",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Indian Marrow",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Fennel",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Curry leaves",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Indian Marrow",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Fennel",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
      {
        "name": "Ginger",
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqvxjZ6Rj_roo_uVg7Tim-FXNfjU2aUObA9Q&s",
        "weight": "1kg",
        "price": "₹40",
        "mrp": "₹199",
        "offer": "10%\nOFF",
        "discount": "10% OFF"
      },
    ];
  }
}

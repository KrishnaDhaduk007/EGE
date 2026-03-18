import 'dart:convert';

import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/customer/models/filter_option_model.dart';
import 'package:ege_main_app/customer/models/wishlist/wishlist_model.dart';
import 'package:ege_main_app/customer/models/wishlist/selected_product_model.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../../utils/storage.dart';
import '../../mobile/screens/cart _checklist/customer_mobile_cart_checklist_screen.dart';

class WishListController extends GetxController {

  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  RxBool isLoadingWishlist = false.obs;
  RxList<WishlistItemModel> wishlistItems = <WishlistItemModel>[].obs;
  RxList<WishlistItemModel> filteredWishlistItems = <WishlistItemModel>[].obs;
  RxString searchQuery = ''.obs;
  RxString loadingProductId = ''.obs;

  final RxBool isLongPressMode = false.obs;
  final RxList<SelectedProduct> selectedProducts = <SelectedProduct>[].obs;
  final RxBool isSubscribing = false.obs;


  @override
  void onInit() {
    final storedToken = GetStorageData().getStorage(GetStorageData.authToken);
    if(storedToken != null){
      getWishlist();
    }
    super.onInit();
  }
  RxInt selectedSortIndex = 0.obs;
  // final List<String> sortOptions = [
  //   AppTexts.ecoFriendly,
  //   AppTexts.organic,
  //   AppTexts.highestPrice,
  //   AppTexts.lowestPrice,
  //   AppTexts.mostPurchases
  // ];

  void updateSelectedSortIndex(int index) {
    selectedSortIndex.value = index;
  }

  final LayerLink layerLink = LayerLink();
  final GlobalKey filterKey = GlobalKey();
  OverlayEntry? overlayEntry;


  RxInt selectedIndex = 0.obs;
  RxBool isSortMenuVisible = false.obs;

  RxString selectedSortOption = AppTexts.highToLowPrice.obs;
  final List<String> sortOptions = [AppTexts.highToLowPrice, AppTexts.lowToHighPrice];
  // final List<String> sortOptions = [AppTexts.highestPrice, AppTexts.lowestPrice];

  void updateSortOption(String option) {
    selectedSortOption.value = option;
  }

  RxInt selectedWishListOption = 0.obs;

  var isCheckoutTapped = false.obs;

  final TextEditingController promoCodeController = TextEditingController();

  RxList<int> quantities = <int>[1, 1, 1].obs;

  void increment(int index) {
    quantities[index]++;
  }

  void decrement(int index) {
    if (quantities[index] > 1) {
      quantities[index]--;
    }
  }

  RxList<bool> favorites = <bool>[false, false, false].obs;

  void toggleFavorite(int index) {
    favorites[index] = !favorites[index];
  }
  void clearAllFilters() {
    List<WishlistItemModel> items = [...wishlistItems];
    filteredWishlistItems.value = items;
  }

  void applySort(int optionIndex) {
    List<WishlistItemModel> items = [...wishlistItems];

    switch (optionIndex) {
      case 0: // Latest Saved
        items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;

      case 1:
        items.sort((a, b) =>
            (b.product?.ratingCount ?? 0).compareTo(a.product?.ratingCount ?? 0));
        break;

      case 2: // Highest Price
        items.sort((a, b) =>
            (b.product?.displayPrice ?? 0).compareTo(a.product?.displayPrice ?? 0));
        break;

      case 3: // Lowest Price
        items.sort((a, b) =>
            (a.product?.displayPrice ?? 0).compareTo(b.product?.displayPrice ?? 0));
        break;

      case 4: // Most Purchases
        items.sort((a, b) =>
            (b.product?.soldKg ?? 0).compareTo(a.product?.soldKg ?? 0));
        break;
    }

    filteredWishlistItems.value = items;
  }
  Map<String, String> categoryMap = {
    "Fresh Vegetables": "Vegetables",
    "Fresh Fruits": "Fruits",
    "Mangoes & Melons": "Fruits",
  };

  void applyCategoryFilter(int optionIndex) {
    print("s,dsln ${optionIndex}");
    List<String> categories = ['Fruits', 'Vegetables', 'Dairy'];

    String selectedCategory = categories[optionIndex];

    filteredWishlistItems.value = wishlistItems.where((item) {
      final apiCategory = item.product?.category ?? '';

      return apiCategory
          .toLowerCase()
          .contains(selectedCategory.toLowerCase());
    }).toList();

  }


  void applyDiscountFilter(int optionIndex) {
    filteredWishlistItems.value = wishlistItems.where((item) {
      return item.product?.offer != null &&
          item.product!.offer.contains('%');
    }).toList();
  }

  List<String> discountOptions = [
    'Cashback',
    'Free Shipping',
    'Discounts',
    'Wholesale Price',
  ];

  List<FilterOption> categoryOptions = [
    FilterOption(
      title: 'Cashback',
      subtitle: 'Get change to pay for shopping.',
      image: "receipt_tax.svg",
    ),
    FilterOption(
      title: 'Free Shipping',
      subtitle: 'Enjoy special marked shop shipping discounts.',
      image: "delivered.svg",
    ),
    FilterOption(
      title: 'Discounts',
      subtitle: 'Anything can be cheaper with a discount.',
      image: "ticket-discount.svg",
    ),
    FilterOption(
      title: 'Wholesale Price',
      subtitle: 'Buy a lot cheaper, various shipping available.',
      image: "promotion.svg",
    ),
  ];

  void getWishlist({String? sortBy}) {
    print("wish 0000 ");
    isLoadingWishlist.value = true;

    Map<String, dynamic> queryParams = {};
    if (sortBy != null && sortBy.isNotEmpty) {
      queryParams['sortBy'] = sortBy;
    }
    print("wish 221111 ");

    ApiClient().getRequest(
      url: ApiConstant.wishlistUrl,
      queryParams: queryParams.isNotEmpty ? queryParams : null,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          print("wish 23234454 ${jsonEncode(data)} ");
          print("cose-xxxxxx ${jsonEncode(data)} ");

          isLoadingWishlist.value = false;
          final response = WishlistResponse.fromJson(data);
          wishlistItems.value = response.wishlist;
          print("wish -- ${jsonEncode(data)}");
          _updateFilteredItems();
        },
        onErrorCallback: (message, statusCode) {
          isLoadingWishlist.value = false;
        },
      ),
    );
  }

  void addToWishlist(String productId, {Function(String)? onSuccess}) {
    loadingProductId.value = productId;
    ApiClient().postRequest(
      url: ApiConstant.wishlistUrl,
      body: {
        ApiParams.productId: productId,
      },
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          loadingProductId.value = '';
          getWishlist();
          if (data['item'] != null && data['item']['_id'] != null) {
            String wishlistItemId = data['item']['_id'];
            Constant().showCommonSnackBar(message: data['message'] ?? "Product added to wishlist");
            onSuccess?.call(wishlistItemId);
          }
        },
        onErrorCallback: (message, statusCode) {
          loadingProductId.value = '';
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }


  void wishListSubcribeItem( List<SelectedProduct> products) {
    Map<String, dynamic> body = {
      "products": products.map((p) => p.toJson()).toList(),
      "interval": "weekly",
      "duration": 4,
      "durationType": "weeks",
      "startDate": DateTime.now().toIso8601String().split('T').first,
      "deliveryAddress": "Customer Home Address...",
      "pincode": "123456",
      "customerContactNumber": "9876543210",
      "paymentMethod": "cash_on_delivery"
    };
    ApiClient().postRequest(
      url: ApiConstant.subscribeCustomUrl,
      body:body,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          isSubscribing.value = false;
          Get.snackbar("Success", "Subscription created successfully");
          isLongPressMode.value = false;
          isSubscribing.value =false;
          selectedProducts.clear();
          Get.to(() => CartChecklistScreen());
        },
        onErrorCallback: (message, statusCode) {
          isSubscribing.value = false;
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  void removeFromWishList({String? productId}) {
    if (productId != null) {
      loadingProductId.value = productId;
      ApiClient().deleteRequest(
        url: ApiConstant.removeFromWishlist(productId),
        listener: CommonApiResponseListener<Map<String, dynamic>>(
          onSuccessCallback: (data) {
            loadingProductId.value = '';
            getWishlist();
            Constant().showCommonSnackBar(message: data['message'] ?? "Product removed from wishlist");
          },
          onErrorCallback: (message, statusCode) {
            loadingProductId.value = '';
            Constant().showCommonSnackBar(message: message, isError: true);
          },
        ),
      );
    }
  }

  void clearWishlistAll() {
    ApiClient().deleteRequest(
      url: ApiConstant.clearWishlist,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          wishlistItems.clear();
        },
        onErrorCallback: (message, statusCode) {},
      ),
    );
  }

  void _updateFilteredItems() {
    List<WishlistItemModel> items = [...wishlistItems];

    if (searchQuery.value.isNotEmpty) {
      items = items.where((item) {
        final product = item.product;
        if (product == null) return false;

        final query = searchQuery.value.toLowerCase();
        final name = product.name.toLowerCase();
        final category = product.category.toLowerCase();
        final description = product.description.toLowerCase();

        return name.contains(query) ||
            category.contains(query) ||
            description.contains(query);
      }).toList();
    }
    filteredWishlistItems.value = items;
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
    _updateFilteredItems();
  }

  bool isProductInWishlist(String productId) {
    return wishlistItems.any((item) => item.product?.id == productId);
  }

  void getWishlistWithSort() {
    String? sortBy;
    
    switch (selectedSortOption.value) {
      case AppTexts.highestPrice:
        sortBy = ApiParams.priceHigh;
        break;
      case AppTexts.lowestPrice:
        sortBy = ApiParams.priceLow;
        break;
      default:
        sortBy = null;
    }
    
    getWishlist(sortBy: sortBy);
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    _updateFilteredItems();
  }
}

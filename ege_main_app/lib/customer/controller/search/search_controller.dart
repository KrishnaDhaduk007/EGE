import 'package:ege_main_app/api_service/api_params.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/api_service/api_client.dart';
import 'package:ege_main_app/api_service/api_const.dart';
import 'package:ege_main_app/api_service/api_listener.dart';
import 'package:ege_main_app/customer/models/search/product_search_model.dart';
import 'package:ege_main_app/customer/models/search/recent_searches_model.dart';
import 'dart:async';

class ProductSearchController extends GetxController {

  @override
  void onClose() {
    timer?.cancel();
    searchValueController.dispose();
    searchFocusNode.dispose();
    super.onClose();
  }

  // void updateClearButtonVisibility() {
  //   showClearButton.value = isSearchFocused.value && searchController.text.isNotEmpty;
  // }
  //
  // void clearSearch() {
  //   searchController.clear();
  //
  //   searchFocusNode.requestFocus();
  //   updateClearButtonVisibility();
  // }
  //
  // void removeRecentSearch(int index) {
  //   recentSearches.removeAt(index);
  // }
  //
  // void clearAllRecentSearches() {
  //   recentSearches.clear();
  // }
  //
  // void onSearchSubmitted(String query) {
  //   if (query.trim().isNotEmpty) {
  //     // Add to recent searches if not already present
  //     if (!recentSearches.contains(query.trim())) {
  //       recentSearches.insert(0, query.trim());
  //     }
  //     // Keep only last 10 searches
  //     if (recentSearches.length > 10) {
  //       recentSearches = recentSearches.sublist(0, 10);
  //     }
  //
  //     // Perform search action here
  //     print('Searching for: $query');
  //
  //     // Navigate to search results or perform search logic
  //     // Navigator.push(context, MaterialPageRoute(builder: (context) => SearchResultsScreen(query: query)));
  //   }
  // }
  //
  // void onRecentSearchTap(String searchTerm) {
  //   searchController.text = searchTerm;
  //   onSearchSubmitted(searchTerm);
  // }

  final TextEditingController searchValueController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  RxBool showClearButton = false.obs;
  RxBool isSearchFocused = false.obs;
  final searchText = ''.obs;
  final showDropdown = false.obs;

  Timer? timer;
  final int debounceDelay = 800;

  RxBool hasSearched = false.obs;
  RxBool isSearchLoading = false.obs;
  RxList<SearchProductData> searchList = <SearchProductData>[].obs;
  ProductSearchModel? searchResponse;
  Pagination? pagination;
  List<SearchResult> searchResults = [];
  RxList<SearchResult> favorites = <SearchResult>[].obs;

  void toggleFavorite(SearchResult item) {
    item.isFavorite = !item.isFavorite;
    if (item.isFavorite) {
      favorites.add(item);
    } else {
      favorites.removeWhere((e) => e.title == item.title);
    }
    update();
  }

  void searchProductsData({
    required String query, String? category, num? minPrice, num? maxPrice, int page = 1, int limit = 20, String? sortBy,
  }) {
    isSearchLoading(true);
    searchList.clear();
    
    Map<String, dynamic> queryParams = {};
    
    // Only add query parameter if it's not empty
    if (query.trim().isNotEmpty) {
      queryParams['q'] = query.trim();
    }
    if (category != null && category.isNotEmpty) {
      queryParams['category'] = category;
    }
    if (minPrice != null) {
      queryParams['minPrice'] = minPrice.toString();
    }
    if (maxPrice != null) {
      queryParams['maxPrice'] = maxPrice.toString();
    }
    if (sortBy != null && sortBy.isNotEmpty) {
      queryParams['sortBy'] = sortBy;
    }
    queryParams['page'] = page.toString();
    queryParams['limit'] = limit.toString();

    ApiClient().getRequest<Map<String, dynamic>>(
      url: "${ApiConstant.productsUrl}/${ApiParams.search}",
      queryParams: queryParams,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          searchResponse = ProductSearchModel.fromJson(data);
          searchList.value = searchResponse?.data ?? [];
          pagination = searchResponse?.pagination;
          hasSearched(true);
          isSearchLoading(false);
        },
        onErrorCallback: (message, statusCode) {
          hasSearched(true);
          isSearchLoading(false);
        },
      ),
    );
  }

  final List<SearchResult> _allItems = [
    SearchResult(
      title: 'Asian Greens',
      subtitle: 'Fresh leafy vegetables',
      imageUrl: 'https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop',
      price: '₹45/kg',
    ),
    SearchResult(
      title: 'Broccoli',
      subtitle: 'Green healthy vegetable',
      imageUrl: 'https://images.unsplash.com/photo-1553621042-f6e147245754?w=300&h=200&fit=crop',
      price: '₹80/kg',
    ),
    SearchResult(
      title: 'Cabbage',
      subtitle: 'Fresh green cabbage',
      imageUrl: 'https://images.unsplash.com/photo-1594282486552-05b4d80fbb9f?w=300&h=200&fit=crop',
      price: '₹25/kg',
    ),
    SearchResult(
      title: 'Spinach',
      subtitle: 'Fresh spinach leaves',
      imageUrl: 'https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop',
      price: '₹30/kg',
    ),
    SearchResult(
      title: 'Lettuce',
      subtitle: 'Crispy lettuce leaves',
      imageUrl: 'https://images.unsplash.com/photo-1622206151226-18ca2c9ab4a1?w=300&h=200&fit=crop',
      price: '₹60/kg',
    ),
    SearchResult(
      title: 'Cauliflower',
      subtitle: 'Fresh white cauliflower',
      imageUrl: 'https://images.unsplash.com/photo-1568584711271-ca40ceed4cec?w=300&h=200&fit=crop',
      price: '₹40/kg',
    ),
  ];

  void onTextChanged(String value) {
    searchText.value = value;
    timer?.cancel();
    
    if (value.isEmpty) {
      showDropdown.value = false;
      hasSearched.value = false;
      searchList.clear();
      return;
    }
    
    showDropdown.value = true;
    
    if (value.length >= 3) {
      timer = Timer(Duration(milliseconds: debounceDelay), () {
        performDebouncedSearch(value.trim());
      });
    }
  }

  void performDebouncedSearch(String query) {
    if (query.isNotEmpty) {
      searchProductsData(query: query);
    }
  }

  void updateClearButtonVisibility() {
    showClearButton.value = isSearchFocused.value && searchValueController.text.isNotEmpty;
  }

  void clearSearch() {
    timer?.cancel();
    searchValueController.clear();
    searchText.value = '';
    showClearButton.value = false;
    hasSearched.value = false;
    searchResults.clear();
    getRecentSearches();
    searchFocusNode.requestFocus();
    updateClearButtonVisibility();
    searchFocusNode.unfocus();
  }

  void removeRecentSearch(int index) {
    if (index < recentSearchesList.length) {
      deleteRecentSearch(recentSearchesList[index].id!);
    }
  }

  void onSearchSubmitted(String query) {
    if (query.trim().isNotEmpty) {
      searchWithSort(query.trim());
      searchFocusNode.unfocus();
    }
  }

  List<SearchResult> performSearch(String query) {
    return _allItems.where((item) {
      return item.title.toLowerCase().contains(query.toLowerCase()) || item.subtitle.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  void onRecentSearchTap(String searchTerm) {
    searchValueController.text = searchTerm;
    searchProductsData(query: searchTerm);
    searchFocusNode.unfocus();
  }

  void clearSearchResults() {
    hasSearched.value = false;
    searchResults.clear();
    getRecentSearches();
  }

  RxBool isRecentSearchesLoading = false.obs;
  RxList<RecentTerm> recentSearchesList = <RecentTerm>[].obs;
  RxList<RecentProduct> recentProductList = <RecentProduct>[].obs;
  RecentSearchesModel? recentSearchesResponse;

  RxBool isDeleteRecentSearchLoading = false.obs;
  RxString deletingRecentSearchId = ''.obs;
  RxBool isDeleteAllRecentSearchesLoading = false.obs;
  
  RxBool isWishlistLoading = false.obs;
  RxSet<String> wishlistProductIds = <String>{}.obs;
  RxString selectedSortOption = AppTexts.highToLowPrice.obs;

  // final List<String> sortOptions = [AppTexts.highestPrice, AppTexts.lowestPrice];
  final List<String> sortOptions = [AppTexts.highToLowPrice, AppTexts.lowToHighPrice];

  // final List<String> sortOptions = [
    // 'Eco-Friendly',
    // 'Organic',
    // 'Highest Price',
    // 'Lowest price',
    // 'Most Purchases',
  // ];

  void updateSortOption(String option) {
    selectedSortOption.value = option;
  }

  void searchWithSort(String query) {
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
    
    // Allow API call even with empty query when sortBy is selected
    searchProductsData(query: query, sortBy: sortBy);
  }

  void getRecentSearches() {
    isRecentSearchesLoading(true);
    ApiClient().getRequest<Map<String, dynamic>>(
      url: ApiConstant.recentSearches,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (response) {
          recentSearchesResponse = RecentSearchesModel.fromJson(response);
          if (recentSearchesResponse?.recentTerms != null) {
            recentSearchesList.value = recentSearchesResponse!.recentTerms!;
            recentProductList.value = recentSearchesResponse!.recentProducts!;
          }
          isRecentSearchesLoading(false);
        },
        onErrorCallback: (error, statusCode) {
          isRecentSearchesLoading(false);
        },
      ),
    );
  }

  void deleteRecentSearch(String recentSearchId) {
    deletingRecentSearchId.value = recentSearchId;
    isDeleteRecentSearchLoading(true);
    ApiClient().deleteRequest<Map<String, dynamic>>(
      url: ApiConstant.deleteRecentSearch(recentSearchId),
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          getRecentSearches();
          Constant().showCommonSnackBar(message: data['message'] ?? AppTexts.recentSearchDeletedSuccessfully);
          isDeleteRecentSearchLoading(false);
          deletingRecentSearchId.value = '';
        },
        onErrorCallback: (message, statusCode) {
          Constant().showCommonSnackBar(message: message, isError: true);
          isDeleteRecentSearchLoading(false);
          deletingRecentSearchId.value = '';
        },
      ),
    );
  }

  void deleteAllRecentSearches() {
    isDeleteAllRecentSearchesLoading(true);
    ApiClient().deleteRequest<Map<String, dynamic>>(
      url: ApiConstant.deleteAllRecentSearches,
      listener: CommonApiResponseListener<Map<String, dynamic>>(
        onSuccessCallback: (data) {
          getRecentSearches();
          Constant().showCommonSnackBar(message: data['message'] ?? AppTexts.allRecentSearchesClearedSuccessfully);
          isDeleteAllRecentSearchesLoading(false);
        },
        onErrorCallback: (message, statusCode) {
          Constant().showCommonSnackBar(message: message, isError: true);
          isDeleteAllRecentSearchesLoading(false);
        },
      ),
    );
  }

}

class SearchResult {
  final String title;
  final String subtitle;
  final String imageUrl;
  final String price;
  bool isFavorite;

  SearchResult({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.price,
    this.isFavorite = false,
  });
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductSearchController extends GetxController {
  // final TextEditingController searchController = TextEditingController();
  // final FocusNode searchFocusNode = FocusNode();
  // RxBool showClearButton = false.obs;
  // RxBool isSearchFocused = false.obs;
  //
  // List<String> recentSearches = [
  //   'Asian greens',
  //   'Broccoli',
  //   'Cabbages',
  // ];
  //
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

  RxBool hasSearched = false.obs;
  List<SearchResult> searchResults = [];
  List<Map<String, String>> suggestions = [
    {
      "title": "Chinese cabbages",
      "price": "\$6.20 per kg",
      "image": "https://example.com/cabbage1.png"
    },
    {
      "title": "Green cabbage",
      "price": "\$4.30 per kg",
      "image": "https://example.com/cabbage2.png"
    },
    {
      "title": "Red cabbage",
      "price": "\$10.80 per kg",
      "image": "https://example.com/cabbage3.png"
    },
  ];
  List<String> recentSearches = [
    'Asian greens',
    'Broccoli',
    'Cabbages',
  ];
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
    showDropdown.value = value.isNotEmpty;
  }

  void updateClearButtonVisibility() {
    showClearButton.value = isSearchFocused.value && searchValueController.text.isNotEmpty;
  }

  void clearSearch() {
    searchValueController.clear();
    searchText.value = '';
    showDropdown.value = false;
    searchFocusNode.requestFocus();
    updateClearButtonVisibility();
  }

  void removeRecentSearch(int index) {
    recentSearches.removeAt(index);
  }

  void clearAllRecentSearches() {
    recentSearches.clear();
  }

  void onSearchSubmitted(String query) {
    if (query.trim().isNotEmpty) {
      if (!recentSearches.contains(query.trim())) {
        recentSearches.insert(0, query.trim());
      }
      if (recentSearches.length > 10) {
        recentSearches = recentSearches.sublist(0, 10);
      }

      hasSearched.value = true;
      searchResults = performSearch(query.trim());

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
    onSearchSubmitted(searchTerm);
  }

  void clearSearchResults() {
    hasSearched.value = false;
    searchResults.clear();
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

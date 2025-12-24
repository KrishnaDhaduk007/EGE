import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_banner_ctegories.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerCategoryController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  var categories = <Category>[].obs;
  var filteredCategories = <Category>[].obs;
  var searchText = ''.obs;
  var selectedIndex = 0.obs;

  // @override
  // void onInit() {
  //   super.onInit();
  // }

  void selectCategory(int index) {
    selectedIndex.value = index;
  }

  void updateSearch(String value) {
    searchText.value = value;
    if (value.isEmpty) {
      filteredCategories.value = categories;
    } else {
      filteredCategories.value = categories.where((category) {
        return category.title.toLowerCase().contains(value.toLowerCase());
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    searchText.value = '';
    filteredCategories.value = categories;
  }
}
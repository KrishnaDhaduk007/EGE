// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class GetHelpController extends GetxController {
//   final List<Map<String, dynamic>> gettingStartedList = [
//     {
//       'image': "clipboard-list.svg",
//       "title": "Getting started",
//       'subtitle': 'Setting up and managing your online store',
//       'articleCount': '20 Articles',
//     },
//     {
//       'image': "tabler_device-desktop-analytics.svg",
//       'title': 'Online store',
//       'subtitle': 'Setting up and managing your online store',
//       'articleCount': '20 Articles',
//     },
//     {
//       'image': "user.svg",
//       'title': 'Account management',
//       'subtitle': 'Managing your account, profile, and settings',
//       'articleCount': '12 Articles',
//     },
//   ];
//
//   final List<Map<String, dynamic>> sellingOnEGEList = const [
//     {
//       'image': "tabler_building-store.svg",
//       'title': 'Online store',
//       'subtitle': 'Sell online for your own EGE Website, Social Media, and more.',
//       'articleCount': '20 Articles',
//     },
//     {
//       'image': "store.svg",
//       'title': 'Sales channels',
//       'subtitle': 'Use online sales channels with EGE to sell your products.',
//       'articleCount': '18 Articles',
//     },
//     {
//       'image': "shopping_image.svg",
//       'title': 'Selective checkout',
//       'subtitle': 'Customize the checkout experience for your online customers.',
//       'articleCount': '8 Articles',
//     },
//   ];
//
//   final List<Map<String, dynamic>> manageItems = const [
//     {
//       'image': "briefcase.svg",
//       'title': 'Products',
//       'subtitle': 'Add your products, build collections, and manage your inventory.',
//       'articleCount': '25 Articles',
//     },
//     {
//       'image': "payment_card.svg",
//       'title': 'Payments',
//       'subtitle': 'Manage how your customers can pay for your products and set up payment.',
//       'articleCount': '15 Articles',
//     },
//     {
//       'image': "location.svg",
//       'title': 'Locations',
//       'subtitle': 'Track inventory and fullfil orders for multiple locations.',
//       'articleCount': '10 Articles',
//     },
//     {
//       'image': "truck-delivery.svg",
//       'title': 'Shipping and Delivery',
//       'subtitle': 'Manage the delivery of products to your customers and set up shipping.',
//       'articleCount': '22 Articles',
//     },
//     {
//       'image': "orders.svg",
//       'title': 'Orders',
//       'subtitle': 'Process, manage, and fullfil existing orders and draft new orders.',
//       'articleCount': '18 Articles',
//     },
//     {
//       'image': "customers.svg",
//       'title': 'Customers',
//       'subtitle': 'Add customer profile to your store and manage customer segments. ',
//       'articleCount': '16 Articles',
//     },
//   ];
// }
import 'package:get/get.dart';
import 'package:ege_main_app/apiservice/api_client.dart';
import 'package:ege_main_app/apiservice/api_const.dart';
import 'package:ege_main_app/apiservice/api_listener.dart';
import 'package:ege_main_app/apiservice/api_params.dart';
import '../../../utils/constant.dart';
import '../../models/f_get_help_model.dart';

class GetHelpController extends GetxController {
  var isLoading = false.obs;

  var gettingStartedList = <GetHelpModel>[].obs;
  var sellingOnEGEList = <GetHelpModel>[].obs;
  var manageItems = <GetHelpModel>[].obs;

  var searchQuery = "".obs;
  var filteredGettingStartedList = <GetHelpModel>[].obs;
  var filteredSellingOnEGEList = <GetHelpModel>[].obs;
  var filteredManageItems = <GetHelpModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    getHelpData();
  }

  void getHelpData() {
    isLoading(true);
    ApiClient().getRequest(
      url: ApiConstant.helpSectionUrl,
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          final List response = data as List;

          gettingStartedList.clear();
          sellingOnEGEList.clear();
          manageItems.clear();

          for (var item in response) {
            final model = GetHelpModel.fromJson(item);

            if (model.title == "Getting Started") {
              gettingStartedList.add(model);
            } else if (model.title == "Selling on EGE") {
              sellingOnEGEList.add(model);
            } else if (model.title == "Manage") {
              manageItems.add(model);
            }
          }

          applyFilter();

          isLoading(false);
        },
        onErrorCallback: (message, code) {
          isLoading(false);
          print("Error: $message");
        },
      ),
    );
  }

  Future<void> postHelpData({
    required String section,
    required String title,
    required String description,
    required int articleCount,
    required String imagePath,
  }) async {
    final file = await ApiClient().createMultipartFile(imagePath);

    ApiClient().postMultipartRequest(
      url: ApiConstant.helpSectionUrl,
      fields: {
        "section": section,
        "title": title,
        "description": description,
        "articleCount": articleCount.toString(),
      },
      files: [file],
      listener: CommonApiResponseListener(
        onSuccessCallback: (data) {
          print("Help section created successfully: $data");
          Constant().showCommonSnackBar(message: "Help section created successfully");
          getHelpData();
        },
        onErrorCallback: (message, code) {
          print("Error creating help section: $message");
          Constant().showCommonSnackBar(message: message, isError: true);
        },
      ),
    );
  }

  void applyFilter() {
    if (searchQuery.value.isEmpty) {
      filteredGettingStartedList.assignAll(gettingStartedList);
      filteredSellingOnEGEList.assignAll(sellingOnEGEList);
      filteredManageItems.assignAll(manageItems);
    } else {
      final query = searchQuery.value.toLowerCase();

      filteredGettingStartedList.assignAll(
        gettingStartedList.where((item) =>
        item.title.toLowerCase().contains(query) ||
            item.description.toLowerCase().contains(query)),
      );

      filteredSellingOnEGEList.assignAll(
        sellingOnEGEList.where((item) =>
        item.title.toLowerCase().contains(query) ||
            item.description.toLowerCase().contains(query)),
      );

      filteredManageItems.assignAll(
        manageItems.where((item) =>
        item.title.toLowerCase().contains(query) ||
            item.description.toLowerCase().contains(query)),
      );
    }
  }
}


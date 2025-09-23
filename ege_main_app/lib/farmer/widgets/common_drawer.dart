import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/farmer/screen/get_help/get_help_screen.dart';
import 'package:ege_main_app/farmer/screen/orders/orders_screen.dart';
import 'package:ege_main_app/farmer/screen/product_details/product_details_screen.dart';
import 'package:ege_main_app/farmer/screen/products/products_screen.dart';
import 'package:ege_main_app/farmer/screen/refer_earn/refer_earn_screen.dart';
import 'package:ege_main_app/farmer/screen/settings_menu/settings_menu_screen.dart';
import 'package:ege_main_app/farmer/screen/transaction/transaction_screen.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommonDrawer extends StatelessWidget {
  const CommonDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            child: Text("Menu"),
          ),
          ListTile(
            onTap: () {
              Navigator.pop(context);
              Future.delayed(const Duration(milliseconds: 200), () {
                Get.to(() => const ProductsScreen());
              });
              // Get.to(() => const ProductsScreen());
              // Get.to(() => ProductsPage());
            },
            title: const CommonText(
              text: "Products",
              fontWeight: AppFontWeights.medium,
            ),
          ),
          ListTile(
            onTap: () {
              Get.to(SettingsMenuScreen());
            },
            title: CommonText(
              text: "Setting",
              fontWeight: AppFontWeights.medium,
            ),
          ),
          ListTile(
            onTap: () {
              Get.to(GetHelpScreen());
            },
            title: CommonText(
              text: "Get Help",
              fontWeight: AppFontWeights.medium,
            ),
          ),
          ListTile(
            onTap: () {
              Get.to(ReferEarnScreen());
            },
            title: CommonText(
              text: "Refer & Earn",
              fontWeight: AppFontWeights.medium,
            ),
          ),
          ListTile(
            onTap: () {
              Get.to(TransactionScreen());
              // Get.to(ProductScreen());
            },
            title: CommonText(
              text: "Transaction",
              fontWeight: AppFontWeights.medium,
            ),
          ),
          ListTile(
            onTap: () {
              Get.to(ProductDetailsScreen());
              // Get.to(ProductScreen());
            },
            title: CommonText(
              text: "Product Details",
              fontWeight: AppFontWeights.medium,
            ),
          ),
          ListTile(
            onTap: () {
              // Get.to(OrdersScreenNew());
              Get.to(OrdersScreen());
              // Get.to(ProductScreen());
            },
            title: CommonText(
              text: "Orders",
              fontWeight: AppFontWeights.medium,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/farmer/screen/get_help/get_help_screen.dart';
import 'package:ege_main_app/farmer/screen/orders/orders_screen.dart';
import 'package:ege_main_app/farmer/screen/product_details/product_details_screen.dart';
import 'package:ege_main_app/farmer/screen/products/products_screen.dart';
import 'package:ege_main_app/farmer/screen/refer_earn/refer_earn_screen.dart';
import 'package:ege_main_app/farmer/screen/settings_menu/settings_menu_screen.dart';
import 'package:ege_main_app/farmer/screen/transaction/transaction_screen.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommonDrawer1 extends StatelessWidget {
  const CommonDrawer1({super.key});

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

class CommonDrawer extends StatelessWidget {
  const CommonDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.48,
      backgroundColor: Colors.grey.withOpacity(0.95),
      child: ListView(
        children: [
          DrawerHeader(
            child: CommonText(
              text: "Menu",
              fontWeight: AppFontWeights.originalBold,
              fontSize: AppDimensions.fontLarge,
            ),
          ),
          ListTile(
            leading: Icon(Icons.shopping_bag_outlined),
            onTap: () {
              Navigator.pop(context);
              Future.delayed(Duration(milliseconds: 200), () {
                Get.to(() => ProductsScreen());
              });
            },
            title: CommonText(
                text: "Products",
                fontWeight: AppFontWeights.medium,
                fontSize: AppDimensions.fontMedium),
          ),
          ListTile(
            leading: Icon(Icons.settings),
            onTap: () {
              Get.to(SettingsMenuScreen());
            },
            title: CommonText(
                text: "Setting",
                fontWeight: AppFontWeights.medium,
                fontSize: AppDimensions.fontMedium),
          ),
          ListTile(
            leading: Icon(Icons.help_outline),
            onTap: () {
              Get.to(GetHelpScreen());
            },
            title: CommonText(
                text: "Get Help",
                fontWeight: AppFontWeights.medium,
                fontSize: AppDimensions.fontMedium),
          ),
          ListTile(
            leading: Icon(Icons.card_giftcard),
            onTap: () {
              Get.to(ReferEarnScreen());
            },
            title: CommonText(
                text: "Refer & Earn",
                fontWeight: AppFontWeights.medium,
                fontSize: AppDimensions.fontMedium),
          ),
          ListTile(
            leading: Icon(Icons.receipt_long),
            onTap: () {
              Get.to(TransactionScreen());
            },
            title: CommonText(
                text: "Transaction",
                fontWeight: AppFontWeights.medium,
                fontSize: AppDimensions.fontMedium),
          ),
          ListTile(
            leading: Icon(Icons.info_outline),
            onTap: () {
              Get.to(ProductDetailsScreen());
            },
            title: CommonText(
                text: "Product Details",
                fontWeight: AppFontWeights.medium,
                fontSize: AppDimensions.fontMedium),
          ),
          ListTile(
            leading: Icon(Icons.shopping_cart_outlined),
            onTap: () {
              Get.to(OrdersScreen());
            },
            title: CommonText(
                text: "Order Details",
                fontWeight: AppFontWeights.medium,
                fontSize: AppDimensions.fontMedium),
          ),
        ],
      ),
    );
  }
}

// enum AppFlavor { customer, farmer, delivery }
//
// class AppConfig {
//   static late AppFlavor appFlavor;
//
//   static String get flavorName {
//     switch (appFlavor) {
//       case AppFlavor.customer:
//         return "Customer";
//       case AppFlavor.farmer:
//         return "Farmer";
//       case AppFlavor.delivery:
//         return "Delivery";
//     }
//   }
//
//   static String get appName {
//     switch (appFlavor) {
//       case AppFlavor.customer:
//         return "EGE Customer";
//       case AppFlavor.farmer:
//         return "EGE Farmer";
//       case AppFlavor.delivery:
//         return "EGE Delivery Partner";
//     }
//   }
// }
import 'package:ege_main_app/api_service/api_params.dart';

enum AppFlavor { customer, farmer, delivery }

class AppConfig {
  static late AppFlavor appFlavor;

  static String get flavorName {
    switch (appFlavor) {
      case AppFlavor.customer:
        return ApiParams.customer;
      case AppFlavor.farmer:
        return ApiParams.farmer;
      case AppFlavor.delivery:
        return ApiParams.delivery;
    }
  }

  static String get roleName {
    switch (appFlavor) {
      case AppFlavor.customer:
        return ApiParams.roleCustomer;
      case AppFlavor.farmer:
        return ApiParams.roleFarmer;
      case AppFlavor.delivery:
        return ApiParams.roleDeliveryPartner;
    }
  }

  static String get appName {
    switch (appFlavor) {
      case AppFlavor.customer:
        return ApiParams.eGECustomer;
      case AppFlavor.farmer:
        return ApiParams.eGEFarmer;
      case AppFlavor.delivery:
        return ApiParams.eGEDeliveryPartner;
    }
  }
}

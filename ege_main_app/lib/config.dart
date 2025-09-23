enum AppFlavor { customer, farmer, delivery }

class AppConfig {
  static late AppFlavor appFlavor;

  static String get flavorName {
    switch (appFlavor) {
      case AppFlavor.customer:
        return "Customer";
      case AppFlavor.farmer:
        return "Farmer";
      case AppFlavor.delivery:
        return "Delivery";
    }
  }
}

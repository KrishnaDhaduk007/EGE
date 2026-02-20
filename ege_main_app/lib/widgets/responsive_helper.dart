import 'package:flutter/material.dart';

class R {
  static double w(BuildContext context) => MediaQuery.of(context).size.width;
  static double h(BuildContext context) => MediaQuery.of(context).size.height;

  static bool isMobile(BuildContext context) => w(context) < 600;
  static bool isTablet(BuildContext context) => w(context) >= 600 && w(context) < 1024;
  static bool isDesktop(BuildContext context) => w(context) >= 1024;

  static double font(BuildContext context, double size) {
    final width = w(context);
    if (width >= 1440) return size;
    if (width >= 1024) return size * 0.92;
    if (width >= 600) return size * 0.85;
    return size * 0.78;
  }

  static EdgeInsets pagePadding(BuildContext context) {
    final width = w(context);
    if (width >= 1440) return EdgeInsets.symmetric(horizontal: width * 0.09);
    if (width >= 1024) return EdgeInsets.symmetric(horizontal: width * 0.06);
    if (width >= 600) return EdgeInsets.symmetric(horizontal: width * 0.04);
    return const EdgeInsets.symmetric(horizontal: 16);
  }
}

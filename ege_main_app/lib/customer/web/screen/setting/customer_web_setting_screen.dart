import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../utils/colors.dart';
import '../../../../utils/constant.dart';
import '../../../controller/subscription/subscription_controller.dart';
import '../../../web_updated/c_web_widget/c_subscription_pack_section.dart';
import '../../../web_updated/c_web_widget/c_web_common_header_widget.dart';
import '../../../web_updated/screens/screens/transaction/c_web_transaction_screen.dart';
import '../../../widgets/common_button_widget.dart';
import '../../../widgets/common_text.dart';
import '../../../widgets/common_web_footer.dart';
import '../../../widgets/spacing_widget.dart';

class CustomerWebSettingScreen extends StatefulWidget {
  const CustomerWebSettingScreen({super.key});

  @override
  State<CustomerWebSettingScreen> createState() => _CustomerWebSettingScreenState();
}

class _CustomerWebSettingScreenState extends State<CustomerWebSettingScreen> {
  final SubscriptionController subscriptionController =
  Get.put(SubscriptionController());

  bool get isMobile => Get.width < 600;
  bool get isTablet => Get.width >= 600 && Get.width < 1024;
  bool get isDesktop => Get.width >= 1024;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            CommonHeaderWidget(
              isTopBanner: false,
              onPressed: (){
                Get.to(CWebTransactionScreen());
              },
            ),
            _buildResponsiveContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveContent() {
    if (isMobile) {
      return _buildMobileLayout();
    } else if (isTablet) {
      return _buildTabletLayout();
    } else {
      return _buildDesktopLayout();
    }
  }

  Widget _buildMobileLayout() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          Spacing.height(30),
          _buildHeaderSection(),
          Spacing.height(30),
          SubscriptionPackSection(
            subscriptionController: subscriptionController,
            title: '',
          ),
          Spacing.height(80),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: CommonWebFooter(),
          ),
        ],
      ),
    );
  }

  Widget _buildTabletLayout() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 50.w),
      child: Column(
        children: [
          Spacing.height(40),
          _buildHeaderSection(),
          Spacing.height(40),
          SubscriptionPackSection(
            subscriptionController: subscriptionController,
            title: '',
          ),
          Spacing.height(100),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: CommonWebFooter(),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 100.w),
      child: Column(
        children: [
          Spacing.height(50),
          _buildHeaderSection(),
          Spacing.height(50),
          SubscriptionPackSection(
            subscriptionController: subscriptionController,
            title: '',
          ),
          Spacing.height(150),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 50.w),
            child: CommonWebFooter(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderSection() {
    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(
            text: 'Manage Subscription',
            fontSize: AppDimensions.fontLarge,
            letterSpacing: 0.1,
            color: AppColors.buttonColor,
            fontWeight: FontWeight.w600,
          ),
          Spacing.height(20),
          SizedBox(
            width: double.infinity,
            child: CommonButton(
              backgroundColor: AppColors.buttonColor,
              height: 45,
              text: 'Pause & Cancel - All Plant',
              onPressed: () {},
            ),
          ),
        ],
      );
    } else {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CommonText(
            text: 'Manage Subscription',
            fontSize: isTablet ? AppDimensions.fontLarge + 1 : AppDimensions.fontLarge + 2,
            letterSpacing: 0.1,
            color: AppColors.buttonColor,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(
            width: isTablet ? 200.w : 250.w,
            child: CommonButton(
              backgroundColor: AppColors.buttonColor,
              height: 45,
              text: isTablet ? 'Pause & Cancel' : 'Pause & Cancel - All Plant',
              fontSize: isTablet ? AppDimensions.fontSmall : AppDimensions.fontMedium,
              onPressed: () {},
            ),
          ),
        ],
      );
    }
  }
}

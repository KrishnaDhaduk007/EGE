import 'package:ege_main_app/customer/controller/cart/cart_controller.dart';
import 'package:ege_main_app/customer/controller/settings/settings_controller.dart';
import 'package:ege_main_app/customer/mobile/screens/cart%20_checklist/customer_mobile_cart_checklist_screen.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/custom_tab_indicator.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

/// add new N. 01/06
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> with SingleTickerProviderStateMixin {
  final SettingsController controller = Get.put(SettingsController());
  final CartController cartController = Get.put(CartController());

  TabController? _tabController;
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    initData();
    _tabController = TabController(length: 2, vsync: this);
    _tabController?.addListener(_handleTabChange);
  }

  initData() {
    cartController.getCartData();
  }
  void _handleTabChange() {
    if (_tabController?.indexIsChanging ?? false) {
      setState(() {
        selectedIndex = _tabController?.index ?? 0;
      });
    }
  }

  @override
  void dispose() {
    _tabController?.removeListener(_handleTabChange);
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_tabController == null) {
      return const Center(child: CommonLoader());
    }

    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        title: AppTexts.notification,
        leading: InkWell(
          onTap: () => Get.back(),
          child: const Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [
          Row(
            children: [
              InkWell(
                onTap: () {
                  Get.to(() => CartChecklistScreen());
                },
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    getSvgImage(ImagePath.bagImageSvg, color: AppColors.buttonColor, height: 22.h),
                    Positioned(
                      top: -12.h,
                      right: -6.h,
                      child: Obx(() {
                        final count = cartController.getCartList.length;
                        if (count == 0) return SizedBox.shrink();
                        return Container(
                          padding: EdgeInsets.all(4.r),
                          constraints: BoxConstraints(minWidth: 15.w, minHeight: 15.h),
                          decoration: BoxDecoration(color: AppColors.alertRed, shape: BoxShape.circle, border: Border.all(color: AppColors.backGroundColor, width: 1.3.w)),
                          alignment: Alignment.center,
                          child: Text(
                            '$count',
                            style: TextStyle(
                              color: AppColors.backGroundColor,
                              fontSize: AppDimensions.fontSmall - 2.sp,
                              fontWeight: AppFontWeights.bold,
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
              // InkWell(
              //   onTap: () {},
              //   child: getSvgImage("bag_image.svg", color: AppColors.buttonColor, height: 24.h, width: 24.w),
              // ),
              Spacing.width(24),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
        child: Column(
          children: [
            // Container(
            //   height: 44.h,
            //   width: double.infinity,
            //   decoration: BoxDecoration(
            //     color: AppColors.lightXXGray,
            //     borderRadius: BorderRadius.circular(30.r),
            //   ),
            //   child: TabBar(
            //     controller: _tabController,
            //     indicator: CustomTabIndicator(
            //       width: 155.w,
            //       height: 40.h,
            //       radius: 30.r,
            //       color: AppColors.pinkMagenta,
            //     ),
            //     dividerColor: Colors.transparent,
            //     labelColor: AppColors.backGroundColor,
            //     unselectedLabelColor: AppColors.blueLightGray,
            //     labelStyle: TextStyle(fontSize: AppDimensions.fontMedium, fontWeight: FontWeight.w700),
            //     unselectedLabelStyle: TextStyle(fontSize: AppDimensions.fontMedium, fontWeight: FontWeight.w500),
            //     tabs: const [
            //       Tab(text: "General"),
            //       Tab(text: "Update"),
            //     ],
            //   ),
            // ),
            // Spacing.height(28),
            Spacing.height(10),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _generalTab(),
                  _buildUpdatesTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _generalTab() {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // CommonButton(
          //   height: 56,
          //   width: double.infinity,
          //   text: 'Push Notification Screen',
          //   backgroundColor: AppColors.buttonColor,
          //   onPressed: () => Get.to(PushNotificationScreen()),
          // ),
          // Spacing.height(16),
          _buildNotificationItem(title: 'Promotion', subtitle: 'Hi Jackson, Vouchers for free ship...', time: '10', image: "promotion.svg"),
          Spacing.height(16),
          _buildNotificationItem(title: 'EGE Payment', subtitle: 'Hi Jackson, Vouchers for free ship...', time: '0', image: "ege-payment.svg"),
          Spacing.height(16),
          _buildNotificationItem(title: 'Payment', subtitle: 'Hi Jackson, Vouchers for free ship...', time: '2', image: "payment_card_rounded.svg"),
          Spacing.height(16),
          _buildNotificationItem(title: 'Info', subtitle: 'Hi Jackson, Vouchers for free ship...', time: '5', image: "question-circle-outlined.svg"),
          Spacing.height(32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: "Transaction",
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontXMedium,
                fontWeight: FontWeight.w700,
              ),
              CommonText(
                text: "Mark all read",
                color: AppColors.darkOrange,
                fontSize: AppDimensions.fontMedium,
                fontWeight: FontWeight.w700,
              ),
            ],
          ),
          Spacing.height(24),
          ListView.builder(
            itemCount: controller.transactionsList.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final item = controller.transactionsList[index];
              final isLast = index == controller.transactionsList.length - 1;
              return Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(16.r),
                        decoration: BoxDecoration(
                          color: AppColors.lightXXGray,
                          shape: BoxShape.circle,
                        ),
                        child: getSvgImage(
                          "transaction_completed.svg",
                          color: AppColors.buttonColor,
                        ),
                      ),
                      Spacing.width(16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: CommonText(
                                    text: item['title']!,
                                    color: AppColors.buttonColor,
                                    fontSize: AppDimensions.fontMedium,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                CommonText(
                                  text: item['time']!,
                                  color: AppColors.blueLightGray,
                                  fontSize: AppDimensions.fontSmall,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            CommonText(
                              text: item['subtitle']!,
                              color: AppColors.blueLightGray,
                              fontSize: AppDimensions.fontSmall,
                              fontWeight: FontWeight.w500,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 14),
                  if (!isLast) Divider(color: AppColors.blueLightGray.withOpacity(0.2), height: 1.h),
                  SizedBox(height: 18),
                ],
              );
            },
          ),
          Spacing.height(32),
        ],
      ),
    );
  }

  Widget _buildNotificationItem({String title = "", String subtitle = "", String time = "", String image = ""}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(color: AppColors.lightXXGray, shape: BoxShape.circle),
          child: getSvgImage(image, color: AppColors.buttonColor),
        ),
        Spacing.width(16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(
                text: title,
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontMedium,
                fontWeight: FontWeight.w700,
              ),
              if (subtitle.isNotEmpty) ...[
                Spacing.height(6),
                CommonText(
                  text: subtitle,
                  color: AppColors.blueLightGray,
                  fontSize: AppDimensions.fontSmall,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ],
          ),
        ),
        Spacing.width(2),
        Container(
          height: 20.h,
          width: 20.w,
          decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.notificationRed),
          child: Center(
            child: CommonText(
              text: time,
              color: AppColors.backGroundColor,
              fontSize: AppDimensions.fontSmall - 4,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Spacing.width(4),
        Icon(Icons.arrow_forward_ios, size: 16.r, color: AppColors.blueLightGray),
      ],
    );
  }

  Widget _buildUpdatesTab() {
    return const Center(child: Text("No updates yet"));
  }
}

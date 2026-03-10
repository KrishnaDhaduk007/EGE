
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/web/screen/address/customer_web_address_screen.dart';
import 'package:ege_main_app/customer/web/widgets/c_profile_details_widget.dart';
import 'package:ege_main_app/customer/web/widgets/c_profile_menu_Item_widget.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_profile_edit_widget.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_profile_quick_action_item.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_header_widget.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/c_web_map.dart';
import 'package:ege_main_app/customer/web_updated/screens/screens/transaction/c_web_transaction_screen.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../delivery/controller/profile/delivery_profile_controller.dart';
import '../../../../utils/app_texts.dart';
import '../../../../widgets/common_loader/common_loader.dart';
import '../../../../widgets/no_data/no_data_found.dart';
import '../../../controller/transaction/customer_transaction_contoller.dart';
import '../../../mobile/screens/settings/notification/push_notification_screen.dart';
import '../../../web_updated/screens/screens/carbon_impact/c_web_carbon_impact_screen.dart';
import '../notification/customer_web_notification_screen.dart';
import '../setting/customer_web_setting_screen.dart';

class CustomerWebProfileScreen extends StatefulWidget {
  CustomerWebProfileScreen({super.key, this.onTap, this.selectedMenuTitle});

  String? selectedMenuTitle;

  final void Function()? onTap;

  @override
  State<CustomerWebProfileScreen> createState() =>
      _CustomerWebProfileScreenState();
}

class _CustomerWebProfileScreenState extends State<CustomerWebProfileScreen> {
  final ProfileController profileController = Get.put(ProfileController());
  final DeliveryProfileController controller =
      Get.put(DeliveryProfileController());
  final ProductSearchController searchController =
      Get.put(ProductSearchController());


  String? _selectedMenuTitle = "Address List";

  @override
  void initState() {
    _selectedMenuTitle = widget.selectedMenuTitle ?? "Address List";
    super.initState();
  }

  bool isEditMode = false;

  String userName = '';
  String userEmail = 'jackson.carter@email.com';
  String userPhone = '+1 234 567 8900';
  String userAddress = '123 Main Street, City, State 12345';

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTabletOrMobile = constraints.maxWidth < 900;
        final isMobile = constraints.maxWidth < 768;
        final isTablet =
            constraints.maxWidth >= 768 && constraints.maxWidth < 1200;
        final isDesktop = constraints.maxWidth >= 1200;

        return Scaffold(
          backgroundColor: AppColors.backGroundColor,
          body: SingleChildScrollView(
            child: Column(
              children: [
                CommonHeaderWidget(
                  onPressed: () {
                    Get.to(CustomerWebManagePlanScreen(
                      subscriptionId: '',
                    ));
                  },
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: Get.width * 0.09),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: 'Profile & Settings',
                        fontSize: AppDimensions.fontXLarge,
                        fontWeight: FontWeight.bold,
                      ),
                      Spacing.height(50),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                              flex: 2,
                              child: _buildLeftSection(
                                  onTap: (title) {
                                    setState(() => _selectedMenuTitle = title);
                                    print('sadfAdfa  $title');
                                  },
                                  settingOnTap: (title) {
                                    setState(() => _selectedMenuTitle = title);
                                    print('sadfAdfa  $title');
                                  },
                                  generalOnTap: (title) {
                                    setState(() => _selectedMenuTitle = title);
                                    print('sadfAdfa  $title');
                                  },
                                  profileController: profileController)),
                          Spacing.width(50),
                          Expanded(
                              flex: 3,
                              child: Column(
                                children: [
                                  _selectedMenuTitle == "Address List"
                                      ? CustomerWebAddressScreen()
                                      : SizedBox(),
                                  Spacing.height(30),
                                  _selectedMenuTitle == "Notifications"
                                      ? CustomerWebPushNotificationScreen()
                                      : SizedBox(),
                                  _selectedMenuTitle == "Transaction"
                                      ? _buildRightSection(
                                          isMobile, isTablet, isDesktop)
                                      : SizedBox(),
                                  _selectedMenuTitle == "Carbon Impact"
                                      ? _buildCarbonImpactSection( isMobile, isTablet, isDesktop)
                                      : SizedBox(),
                                  _selectedMenuTitle == "Account Setting"
                                      ? Obx(
                                          () {
                                            final profile = profileController
                                                .profileData.value;
                                            final fName =
                                                profile?.firstName ?? '';
                                            final lName =
                                                profile?.lastName ?? '';
                                            final firstName = fName.isNotEmpty
                                                ? fName[0].toUpperCase() +
                                                    fName
                                                        .substring(1)
                                                        .toLowerCase()
                                                : '';
                                            final lastName = lName.isNotEmpty
                                                ? lName[0].toUpperCase() +
                                                    lName
                                                        .substring(1)
                                                        .toLowerCase()
                                                : '';

                                            final profileName =
                                                firstName.isNotEmpty &&
                                                        lastName.isNotEmpty
                                                    ? '$firstName $lastName'
                                                    : lastName.isNotEmpty
                                                        ? firstName
                                                        : AppTexts.loading;
                                            final profileImage =
                                                profileController
                                                    .profileImageUrl.value;

                                            return ProfileEditWidget(
                                              profileImageUrl: profileImage,
                                              initialName: profileName,
                                              initialEmail:
                                                  profile?.email ?? "",
                                              initialPhone:
                                                  profile?.mobile ?? "",
                                              initialAddress: userAddress,
                                              isLoading: controller
                                                  .isUpdateProfileLoading.value,
                                              onSave: (updatedData) {
                                                print(
                                                    " profileController.profileImageFile.value ${profileController.profileImageFile.value}");
                                                controller.updateProfileData(
                                                  email: updatedData['email'] ??
                                                      "",
                                                  firstName:
                                                      updatedData['name'] ?? "",
                                                  mobile:
                                                      updatedData['phone'] ??
                                                          "",
                                                  profileImage: controller
                                                      .profileImageFile.value,
                                                );
                                              },
                                              onCancel: () {
                                                setState(() {
                                                  isEditMode = false;
                                                });
                                              },
                                              isShowAddress: false,
                                            );
                                          },
                                        )
                                      : SizedBox(),
                                ],
                              )),
                          // Expanded(flex: 3, child: _buildRightSection()),
                        ],
                      ),
                      Spacing.height(80),
                      CommonWebFooter(
                        padding: EdgeInsets.zero,
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLeftSection(
      {void Function(String title)? onTap,
      void Function(String generalTitle)? generalOnTap,
      void Function(String settingtitle)? settingOnTap,
      required ProfileController profileController}) {
    return Obx(
      () {
        final profile = profileController.profileData.value;
        final fName = profile?.firstName ?? '';
        final lName = profile?.lastName ?? '';
        final firstName = fName.isNotEmpty
            ? fName[0].toUpperCase() + fName.substring(1).toLowerCase()
            : '';
        final lastName = lName.isNotEmpty
            ? lName[0].toUpperCase() + lName.substring(1).toLowerCase()
            : '';

        String userNamee = firstName.isNotEmpty && lastName.isNotEmpty
            ? '$firstName $lastName'
            : lastName.isNotEmpty
                ? firstName
                : AppTexts.loading;
        userName = userNamee;

        final profileImage = profileController.profileImageUrl.value;

        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.buttonColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    topRight: Radius.circular(16.r),
                  ),
                ),
                child: Column(
                  children: [
                    Spacing.height(20),
                    Container(
                      height: 80.h,
                      width: 80.w,
                      decoration: BoxDecoration(
                        color: AppColors.backGroundColor,
                        shape: BoxShape.circle,
                        image: DecorationImage(
                            image: NetworkImage(profileImage),
                            fit: BoxFit.cover),
                      ),
                    ),
                    Spacing.height(16),
                    CommonText(
                      text: fName,
                      color: AppColors.backGroundColor,
                      fontSize: AppDimensions.fontLarge,
                      fontWeight: FontWeight.w700,
                    ),
                    Spacing.height(8),
                    CommonButton(
                      text: 'Subscribe Member',
                      fontSize: AppDimensions.fontSmall,
                      backgroundColor: AppColors.darkOrange,
                      textColor: AppColors.backGroundColor,
                      height: 60.h,
                      icon: getSvgImage("diamond.svg",
                          color: AppColors.backGroundColor,
                          height: 25.h,
                          width: 25.w),
                      onPressed: () {},
                    ),
                    Spacing.height(32),
                  ],
                ),
              ),
              Spacing.height(22),
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingLarge,
                    vertical: AppDimensions.paddingMedium - 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: AppColors.borderColor,
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: 'Quick View',
                      color: AppColors.buttonColor,
                      fontSize: AppDimensions.fontXMedium + 2,
                      fontWeight: AppFontWeights.bold,
                    ),
                    Spacing.height(16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: List.generate(
                        profileController.quickActions.length,
                        (index) => ProfileQuickActionItem(
                          image: profileController.quickActions[index]['icon']!,
                          label: profileController.quickActions[index]
                              ['label']!,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Spacing.height(22),
              Container(
                padding: EdgeInsets.only(
                  left: AppDimensions.paddingLarge,
                  right: AppDimensions.paddingLarge,
                  top: AppDimensions.paddingMedium - 4,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: AppColors.borderColor,
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    ...List.generate(
                      profileController.profileMenuItems.length,
                      (index) {
                        final String title = profileController
                            .profileMenuItems[index]['title'] as String;

                        return ProfileMenuItem(
                          image: profileController.profileMenuItems[index]
                              ['icon'],
                          title: title,
                          onTap: () => onTap?.call(title),
                          isLast: index ==
                              profileController.profileMenuItems.length - 1,
                        );
                      },
                    ),
                  ],
                ),
              ),
              Spacing.height(15),
              Container(
                padding: EdgeInsets.only(
                  left: AppDimensions.paddingLarge,
                  right: AppDimensions.paddingLarge,
                  top: AppDimensions.paddingMedium - 4,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: AppColors.borderColor,
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: "General",
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.blueLightGray,
                    ),
                    Spacing.height(12),
                    ...List.generate(
                      profileController.generalMenuItems.length,
                      (index) {
                        final String generalTitle = profileController
                            .generalMenuItems[index]['title'] as String;

                        return ProfileMenuItem(
                          image: profileController.generalMenuItems[index]
                              ['icon'],
                          title: generalTitle,
                          // onTap: profileController.generalMenuItems[index]['onTap'],
                          onTap: () => generalOnTap?.call(generalTitle),
                          isLast: index ==
                              profileController.generalMenuItems.length - 1,
                        );
                      },
                    ),
                  ],
                ),
              ),
              Spacing.height(15),
              Container(
                padding: EdgeInsets.only(
                  left: AppDimensions.paddingLarge,
                  right: AppDimensions.paddingLarge,
                  top: AppDimensions.paddingMedium - 4,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: AppColors.borderColor,
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: "Setting",
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.blueLightGray,
                    ),
                    Spacing.height(12),
                    ...List.generate(
                      profileController.settingMenuItems.length,
                      (index) {
                        final String settingtitle = profileController
                            .settingMenuItems[index]['title'] as String;

                        return ProfileMenuItem(
                          image: profileController.settingMenuItems[index]
                              ['icon'],
                          title: settingtitle,
                          // onTap: profileController.generalMenuItems[index]['onTap'],
                          onTap: () => settingOnTap?.call(settingtitle),
                          isLast: index ==
                              profileController.settingMenuItems.length - 1,
                        );
                      },
                    ),
                  ],
                ),
              ),
              Spacing.height(15),
              Container(
                padding: EdgeInsets.only(
                  left: AppDimensions.paddingLarge,
                  right: AppDimensions.paddingLarge,
                  top: AppDimensions.paddingMedium - 4,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: AppColors.borderColor,
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: "Others",
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.bold,
                      color: AppColors.blueLightGray,
                    ),
                    Spacing.height(12),
                    ...List.generate(
                      profileController.othersMenuItems.length,
                      (index) => ProfileMenuItem(
                        image: profileController.othersMenuItems[index]['icon'],
                        title: profileController.othersMenuItems[index]
                            ['title'],
                        onTap: profileController.othersMenuItems[index]
                            ['onTap'],
                        isLast: index ==
                            profileController.othersMenuItems.length - 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCarbonImpactSection(isMobile, isTablet, isDesktop) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Spacing.height(50),
        CommonText(
          text: 'Carbon Impact',
          fontSize: AppDimensions.fontXMedium,
          fontWeight: AppFontWeights.originalBold,
        ),
        Spacing.height( 100),
        _buildStatsCard(),
        const SizedBox(height: 20),
        _buildOthersSavedCard(),
        Spacing.height(20),
        CommonText(
          text: 'Benefit',
          fontSize: AppDimensions.fontXMedium,
          fontWeight: AppFontWeights.originalBold,
        ),
        Spacing.height(20),
        _buildBenefitCards(),
      ],
    );
  }

  Widget _buildRightSection(isMobile, isTablet, isDesktop) {
    return Column(children: [
      _buildHeaderSection(isTablet),
      Spacing.height(isMobile ? 40 : 50),
      _buildTransactionsTable(isMobile, isTablet, isDesktop),
      const SizedBox(height: 20),
      _buildPaginationSection(isMobile)
    ]);
  }

  Widget _buildStatsCard() {
    final w = MediaQuery.of(context).size.width;
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingLarge,
      ),
      height: 250,
      width: w/3,
      padding: AppDimensions.marginAllMedium,
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: "${profileController.co2SummaryData.value?.summary.message}",
                    color: AppColors.buttonColor,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.originalBold,
                  ),
                  Spacing.height(2),
                  CommonText(
                    text: "${profileController.co2SummaryData.value?.summary.totalCO2SavedGrams} ${AppTexts.kg}",
                    color: AppColors.darkGreen,
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: FontWeight.w700,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  CommonText(
                    text: "Points earned",
                    color: AppColors.buttonColor,
                    fontSize:  AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.originalBold,
                  ),
                  Spacing.height(2),
                  CommonText(
                    text: "${profileController.co2SummaryData.value?.summary.totalRewardPoints}",

                    color: AppColors.darkOrange,
                    fontSize:  AppDimensions.fontMedium,
                    fontWeight: FontWeight.w700,
                  ),
                ],
              ),
            ],
          ),
          Obx(() {
            if (profileController.isCO2SummaryLoading.value) {
              return const CircularProgressIndicator();
            }

            if (profileController.co2SummaryData.value == null) {
              return const Text("No Data");
            }

            return _buildLineChart();
          })
        ],
      ),
    );
  }
  Widget _buildLineChart() {
    final controller = Get.find<ProfileController>();

    final spots = controller.getCO2ChartSpots();
    final months = controller.getMonths();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 140,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          borderData: FlBorderData(show: false),

          titlesData: FlTitlesData(
            topTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),

            /// Bottom months from API
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                getTitlesWidget: (value, meta) {

                  if (value.toInt() >= months.length) {
                    return const SizedBox();
                  }

                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: CommonText(
                      text: months[value.toInt()],
                      fontSize: AppDimensions.fontSmall - 5,
                      color: AppColors.blueLightGray,
                      fontWeight: FontWeight.w600,
                    ),
                  );
                },
              ),
            ),
          ),

          lineBarsData: [

            /// CO2 SAVED LINE
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: AppColors.darkOrange,
              barWidth: 3,
              dotData: FlDotData(show: false),

              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    AppColors.darkOrange.withOpacity(0.3),
                    Colors.transparent
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLineChart1() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      height: 120,
      child: LineChart(
        LineChartData(
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final dates = [
                    '24 May',
                    '25 May',
                    '26 May',
                    '27 May',
                    '28 May'
                  ];
                  if (value.toInt() >= 0 && value.toInt() < dates.length) {
                    return CommonText(
                      text: dates[value.toInt()],
                      color: AppColors.blueLightGray,
                      fontSize: AppDimensions.fontSmall - 2,
                      fontWeight: FontWeight.w600,
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            leftTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: false)),
            topTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: false)),
          ),
          gridData: FlGridData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 1),
                FlSpot(1, 2.2),
                FlSpot(2, 1.8),
                FlSpot(3, 2.5),
                FlSpot(4, 2),
              ],
              isCurved: true,
              color: AppColors.darkOrange,
              barWidth: 1,
              dotData: FlDotData(show: false),
            ),
            LineChartBarData(
              spots: const [
                FlSpot(0, 1.5),
                FlSpot(1, 1.7),
                FlSpot(2, 2.8),
                FlSpot(3, 2.2),
                FlSpot(4, 2.9),
              ],
              isCurved: true,
              color: AppColors.greenColor,
              barWidth: 1,
              dotData: FlDotData(show: false),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOthersSavedCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonText(
                text: "What's other saved",
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontMedium,
                fontWeight: FontWeight.w700,
              ),
              CommonText(
                text: "100mg CO2 Average",
                color: AppColors.buttonColor,
                fontSize: AppDimensions.fontSmall - 2,
                fontWeight: FontWeight.w700,
              ),
            ],
          ),
          Spacing.height(16),
          SegmentedPercentBar(you: 0.70, others: 0.3),
          Spacing.height(16),
          CommonText(
            text:
            "Others are saving more CO2 and earn their you. Compare and discover easy ways to catch up!",
            color: AppColors.blueLightGray,
            fontSize: AppDimensions.fontSmall - 2,
            fontWeight: FontWeight.w500,
          ),
          Spacing.height(16),
        ],
      ),
    );
  }



  Widget _buildBenefitCards() {
    final w = MediaQuery.of(context).size.width;

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: List.generate(profileController.items.length, (index) {
        final item = profileController.items[index];
        return SizedBox(
          width: w / 4,
          height: 80,
          child: Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.backGroundColor,
              borderRadius: BorderRadius.circular(12),
              border:
              Border.all(color: AppColors.lightXGray, width: 1),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.lightXXGray,
                    shape: BoxShape.circle,
                  ),
                  child: getSvgImage(item['icon']),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        item['title'],
                        style: TextStyle(
                          fontSize: AppDimensions.fontMedium,
                          fontWeight: FontWeight.w700,
                          color: AppColors.buttonColor,
                        ),
                      ),
                      if ((item['subtitle'] as String).isNotEmpty)
                        Text(
                          item['subtitle'],
                          style: TextStyle(
                            fontSize: AppDimensions.fontSmall,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blueLightGray,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios,
                    color: AppColors.blueLightGray, size: 16),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildPaginationRow() {
    final pageNumbers = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(Icons.chevron_left,
              color: AppColors.blackColor.withOpacity(0.2)),
          onPressed: () {},
        ),
        for (var i = 1; i <= 5; i++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
            child: Container(
              decoration: BoxDecoration(color: i == 2 ? Colors.green.withOpacity(0.2) : Colors.transparent, borderRadius: BorderRadius.circular(8)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 10),
                child: CommonText(
                  text: "$i",
                  fontSize: AppDimensions.fontNenoSmall,
                  color: i == 2 ? AppColors.greenColor : AppColors.blackColor.withOpacity(0.2),
                  fontWeight: AppFontWeights.originalBold,
                ),
              ),
            ),
          ),
        IconButton(
          icon: Icon(Icons.chevron_right,
              color: AppColors.blackColor.withOpacity(0.2)),
          onPressed: () {},
        ),
      ],
    );

    final dropdown = DropdownButtonHideUnderline(
      child: DropdownButton<int>(
        value: 5,
        items: [5, 10, 20]
            .map((e) => DropdownMenuItem<int>(
            value: e,
            child: CommonText(
              text: "Show result:        $e",
              fontSize: AppDimensions.fontNenoSmall,
              color: AppColors.slateGray,
              fontWeight: AppFontWeights.originalBold,
            )))
            .toList(),
        dropdownColor: AppColors.backGroundColor,
        onChanged: (_) {},
        icon: const Icon(Icons.keyboard_arrow_down_rounded),
      ),
    );


    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [dropdown, pageNumbers],
    );
  }




  Widget _buildHeaderSection(bool isTablet) {
    final CustomerTransactionController customerTransactionController =
        Get.put(CustomerTransactionController());

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CommonText(
          text: 'Transactions',
          fontSize:
              isTablet ? AppDimensions.fontMedium : AppDimensions.fontXMedium,
          fontWeight: AppFontWeights.originalBold,
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF0A0F2C),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonText(
                text: 'Total Spend ',
                fontSize: AppDimensions.fontNenoSmall - 4,
                color: AppColors.blueLightGray,
                fontWeight: AppFontWeights.normal,
              ),
              Spacing.width(4),
              Obx(() {
                return  CommonText(
                  text: "₹${customerTransactionController.totalSuccessAmount.value.toStringAsFixed(2)}",
                fontSize: isTablet
                      ? AppDimensions.fontMedium
                      : AppDimensions.fontXMedium,
                  color: AppColors.backGroundColor,
                  fontWeight: AppFontWeights.originalBold,
                );
              },)
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionsTable(bool isMobile, bool isTablet, bool isDesktop) {
    final CustomerTransactionController customerTransactionController =
        Get.put(CustomerTransactionController());

    return Column(
      children: [
        // Table headers
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Expanded(
                flex: isTablet ? 2 : 2,
                child: _buildTableHeader('Product Info', isTablet),
              ),
              if (isTablet || isDesktop) ...[
                Expanded(
                  flex: isTablet ? 2 : 2,
                  child: _buildTableHeader('Transaction Date', isTablet),
                ),
                Expanded(
                  flex: isTablet ? 2 : 2,
                  child: _buildTableHeader('Transaction Type', isTablet),
                ),
                Expanded(
                  flex: isTablet ? 2 : 2,
                  child: _buildTableHeader('Transaction Price', isTablet),
                ),
                Expanded(
                  flex: isTablet ? 1 : 1,
                  child: _buildTableHeader('Status', isTablet),
                ),
              ],
            ],
          ),
        ),
        const Divider(),
        Obx(
          () {
            if (customerTransactionController.isHistoryLoading.value) {
              return Center(child: CommonLoader(color: AppColors.buttonColor));
            }

            if (customerTransactionController.getFilteredTransactionCount() ==
                0) {
              return NoDataFound(message: AppTexts.noTransactionsFound);
            }

            return  ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: customerTransactionController
                  .getTransactionsByDate()
                  .keys
                  .length,
              itemBuilder: (context, index) {

                final groupedTransactions =
                customerTransactionController.getTransactionsByDate();

                final createAtDate = groupedTransactions.keys.toList()
                  ..sort((a, b) => b.compareTo(a));

                final createDate = createAtDate[index];
                final transactionsForDate = groupedTransactions[createDate]!;

                return Column(
                  children: transactionsForDate.map((order) {

                    return Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Expanded(
                            flex: isTablet ? 2 : 2,
                            child: Row(
                              children: [
                                getSvgImage("arrow-bar-up.svg",
                                    height: 22.h, width: 22.w),
                                Spacing.width(10),
                                Expanded(
                                  child: CommonText(
                                    text:
                                    "${AppTexts.order} #${order.orderId?.sId ?? '-'}",
                                    fontSize:  AppDimensions.fontNenoSmall-4,
                                    color: AppColors.blackColor,
                                    fontWeight: AppFontWeights.originalBold,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (isTablet || isDesktop) ...[
                            Expanded(
                              flex: isTablet ? 2 : 2,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 40.0),
                                child: CommonText(
                                  text: getCreateAtDate(order.createdAt),
                                  fontSize:  AppDimensions.fontNenoSmall-4,
                                  color: AppColors.blackColor,
                                  fontWeight: AppFontWeights.originalBold,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: isTablet ? 2 : 2,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 40.0),
                                child: CommonText(
                                  text: "${order.orderId?.paymentType ?? '-'}",
                                  fontSize: AppDimensions.fontNenoSmall-4,
                                  color: AppColors.blackColor,
                                  fontWeight: AppFontWeights.originalBold,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: isTablet ? 2 : 2,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 40.0),
                                child: CommonText(
                                  text: "${order.orderId?.totalAmount ?? '-'}",
                                  fontSize:  AppDimensions.fontNenoSmall-4,
                                  color: AppColors.blackColor,
                                  fontWeight: AppFontWeights.originalBold,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: isTablet ? 1 : 1,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: _statusColor(
                                      "${order.paymentStatus}"),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: CommonText(
                                  text: "${order.paymentStatus}",
                                  fontSize: AppDimensions.fontNenoSmall,
                                  color: _statusTextColor(
                                      "${order.paymentStatus}"),
                                  fontWeight: AppFontWeights.originalBold,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  }).toList(),
                );
              },
            );
          },
        ),

      ],
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case "Completed":
        return Colors.green.shade100;
      case "failed":
        return Colors.red.shade100;
      case "pending":
        return Colors.yellow.shade100;
      case "succeeded":
        return Colors.green.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  Color _statusTextColor(String status) {
    switch (status) {
      case "Completed":
        return Colors.green;
      case "failed":
        return Colors.red;
      case "pending":
        return Colors.black.withOpacity(0.5);
      case "succeeded":
        return Colors.green;
      default:
        return Colors.black;
    }
  }

  Widget _buildTableHeader(String text, bool isTablet) {
    return Row(
      children: [
        CommonText(
          text: text,
          fontSize:
              isTablet ? AppDimensions.fontSmall : AppDimensions.fontNenoSmall,
          color: AppColors.slateGray,
          fontWeight: AppFontWeights.originalBold,
        ),
        Spacing.width(4),
        getSvgImage("arrows_sort.svg", height: 20.h, width: 20.w),
      ],
    );
  }
  Widget _buildPaginationSection(bool isMobile) {
    final CustomerTransactionController controller =
    Get.find<CustomerTransactionController>();

    return Obx(() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Obx(() {
            return  CommonText(
              text: "Show result: ${controller.transactions.length}",
              fontSize: AppDimensions.fontNenoSmall,
              color: AppColors.slateGray,
              fontWeight: AppFontWeights.originalBold,
            );
          },),
          Row(
            children: [
              /// Previous Button
              IconButton(
                icon: Icon(
                  Icons.chevron_left,
                  color: controller.hasPrevPage.value
                      ? AppColors.blackColor
                      : AppColors.blackColor.withOpacity(0.2),
                ),
                onPressed: controller.hasPrevPage.value
                    ? () {
                  controller.getPaymentHistory(
                      page: controller.currentPage.value - 1);
                }
                    : null,
              ),

              /// Page Numbers
              for (var i = 1; i <= controller.totalPages.value; i++)
                GestureDetector(
                  onTap: () {
                    controller.getPaymentHistory(page: i);
                  },
                  child: Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                    child: Container(
                      decoration: BoxDecoration(
                        color: i == controller.currentPage.value
                            ? Colors.green.withOpacity(0.2)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        child: CommonText(
                          text: "$i",
                          fontSize: AppDimensions.fontNenoSmall,
                          color: i == controller.currentPage.value
                              ? AppColors.greenColor
                              : AppColors.blackColor,
                          fontWeight: AppFontWeights.originalBold,
                        ),
                      ),
                    ),
                  ),
                ),

              /// Next Button
              IconButton(
                icon: Icon(
                  Icons.chevron_right,
                  color: controller.hasNextPage.value
                      ? AppColors.blackColor
                      : AppColors.blackColor.withOpacity(0.2),
                ),
                onPressed: controller.hasNextPage.value
                    ? () {
                  controller.getPaymentHistory(
                      page: controller.currentPage.value + 1);
                }
                    : null,
              ),
            ],
          )
        ],
      );
    });
  }
}

class LanguageSelectionWidget extends StatefulWidget {
  final Function(String) onLanguageSelected;

  const LanguageSelectionWidget({
    super.key,
    required this.onLanguageSelected,
  });

  @override
  State<LanguageSelectionWidget> createState() =>
      _LanguageSelectionWidgetState();
}

class _LanguageSelectionWidgetState extends State<LanguageSelectionWidget> {
  String selectedLanguage = "English (US)";

  final List<Map<String, String>> languages = [
    {"name": "English (US)", "flag": "🇺🇸"},
    {"name": "English (ENG)", "flag": "🇬🇧"},
    {"name": "Indonesian", "flag": "🇮🇩"},
    {"name": "Russia", "flag": "🇷🇺"},
    {"name": "French", "flag": "🇫🇷"},
    {"name": "Chinese", "flag": "🇨🇳"},
    {"name": "Germany", "flag": "🇩🇪"},
    {"name": "Netherland", "flag": "🇳🇱"},
    {"name": "Japanese", "flag": "🇯🇵"},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Select Language",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, // ek row me 3
              childAspectRatio: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: languages.length,
            itemBuilder: (context, index) {
              final lang = languages[index];
              final isSelected = selectedLanguage == lang["name"];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedLanguage = lang["name"]!;
                  });
                  widget.onLanguageSelected(selectedLanguage);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected ? Colors.orange : Colors.grey.shade300,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                            color: AppColors.lightXGray,
                            shape: BoxShape.circle),
                        child: getSvgImage("us_falg.svg"),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          lang["name"]!,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (isSelected)
                        const Icon(Icons.check_circle, color: Colors.orange),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

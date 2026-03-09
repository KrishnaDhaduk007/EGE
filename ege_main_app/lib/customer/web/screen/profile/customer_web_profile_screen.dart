// import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
// import 'package:ege_main_app/customer/controller/search/search_controller.dart';
// import 'package:ege_main_app/customer/web/widgets/c_profile_details_widget.dart';
// import 'package:ege_main_app/customer/web/widgets/c_profile_menu_Item_widget.dart';
// import 'package:ege_main_app/customer/web/widgets/c_web_profile_edit_widget.dart';
// import 'package:ege_main_app/customer/web/widgets/c_web_profile_quick_action_item.dart';
// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/common_web_appbar.dart';
// import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class CWebProfileScreen extends StatefulWidget {
//   const CWebProfileScreen({super.key});
//
//   @override
//   State<CWebProfileScreen> createState() => _CWebProfileScreenState();
// }
//
// class _CWebProfileScreenState extends State<CWebProfileScreen> {
//   final ProfileController profileController = Get.put(ProfileController());
//   final ProductSearchController searchController = Get.put(ProductSearchController());
//   bool isEditMode = false;
//
//   String userName = 'Jackson Carter';
//   String userEmail = 'jackson.carter@email.com';
//   String userPhone = '+1 234 567 8900';
//   String userAddress = '123 Main Street, City, State 12345';
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final isTabletOrMobile = constraints.maxWidth < 900;
//         return Scaffold(
//           backgroundColor: AppColors.backGroundColor,
//           body: SingleChildScrollView(
//             padding: AppDimensions.paddingAllMedium,
//             child: Center(
//               child: ConstrainedBox(
//                 constraints: BoxConstraints(maxWidth: 1200.w),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CommonWebAppbar(
//                       controller: searchController.searchValueController,
//                       focusNode: searchController.searchFocusNode,
//                       onChanged: searchController.onTextChanged,
//                       searchItems: searchController.performSearch(searchController.searchText.value),
//                       onSearchItemSelected: (item) {
//                         searchController.onSearchSubmitted(item.title);
//                       },
//                       bagTap: () {},
//                       notificationTap: () {},
//                       padding: EdgeInsets.zero,
//
//                     ),
//                     Row(
//                       children: [
//                         CommonText(
//                           text: 'Profile',
//                           fontSize: AppDimensions.fontXLarge,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         Spacer(),
//                         if (!isEditMode)
//                           CommonButton(
//                             text: 'Edit Profile',
//                             backgroundColor: AppColors.buttonColor,
//                             textColor: AppColors.backGroundColor,
//                             onPressed: () {
//                               setState(() {
//                                 isEditMode = true;
//                               });
//                             },
//                           ),
//                       ],
//                     ),
//                     Spacing.height(45),
//                     isTabletOrMobile
//                         ? Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               _buildLeftSection(),
//                               Spacing.height(24),
//                               _buildRightSection(),
//                             ],
//                           )
//                         : Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Expanded(flex: 2, child: _buildLeftSection()),
//                               Spacing.width(50),
//                               Expanded(flex: 3, child: _buildRightSection()),
//                             ],
//                           ),
//                     Spacing.height(80),
//                     CommonWebFooter(
//                       padding: EdgeInsets.zero,
//                     )
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildLeftSection() {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16.r),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: double.infinity,
//             decoration: BoxDecoration(
//               color: AppColors.buttonColor,
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(16.r),
//                 topRight: Radius.circular(16.r),
//               ),
//             ),
//             child: Column(
//               children: [
//                 Spacing.height(20),
//                 Container(
//                   height: 80.h,
//                   width: 80.w,
//                   decoration: BoxDecoration(
//                     color: AppColors.backGroundColor,
//                     shape: BoxShape.circle,
//                     image: DecorationImage(
//                       image: NetworkImage(
//                         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSg5rJ9bo6bWmO5V55oahnFe3fH8B38cp6guQ&s",
//                       ),
//                     ),
//                   ),
//                 ),
//                 Spacing.height(16),
//                 CommonText(
//                   text: userName,
//                   color: AppColors.backGroundColor,
//                   fontSize: AppDimensions.fontLarge,
//                   fontWeight: FontWeight.w700,
//                 ),
//                 Spacing.height(8),
//                 CommonButton(
//                   text: 'Subscribe Member',
//                   fontSize: AppDimensions.fontSmall,
//                   backgroundColor: AppColors.darkOrange,
//                   textColor: AppColors.backGroundColor,
//                   height: 60.h,
//                   icon: getSvgImage("diamond.svg",
//                       color: AppColors.backGroundColor,
//                       height: 25.h,
//                       width: 25.w),
//                   onPressed: () {},
//                 ),
//                 Spacing.height(32),
//               ],
//             ),
//           ),
//           Spacing.height(22),
//           Container(
//             padding: EdgeInsets.symmetric(
//                 horizontal: AppDimensions.paddingLarge,
//                 vertical: AppDimensions.paddingMedium - 4),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(16.r),
//               border: Border.all(
//                 color: AppColors.borderColor,
//                 width: 1,
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CommonText(
//                   text: 'Quick View',
//                   color: AppColors.buttonColor,
//                   fontSize: AppDimensions.fontXMedium + 2,
//                   fontWeight: AppFontWeights.bold,
//                 ),
//                 Spacing.height(16),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: List.generate(
//                     profileController.quickActions.length,
//                     (index) => ProfileQuickActionItem(
//                       image: profileController.quickActions[index]['icon']!,
//                       label: profileController.quickActions[index]['label']!,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Spacing.height(22),
//           Container(
//             padding: EdgeInsets.only(
//               left: AppDimensions.paddingLarge,
//               right: AppDimensions.paddingLarge,
//               top: AppDimensions.paddingMedium - 4,
//             ),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(16.r),
//               border: Border.all(
//                 color: AppColors.borderColor,
//                 width: 1,
//               ),
//             ),
//             child: Column(
//               children: [
//                 ...List.generate(
//                   profileController.profileMenuItems.length,
//                   (index) => ProfileMenuItem(
//                     image: profileController.profileMenuItems[index]['icon'],
//                     title: profileController.profileMenuItems[index]['title'],
//                     onTap: profileController.profileMenuItems[index]['onTap'],
//                     isLast:
//                         index == profileController.profileMenuItems.length - 1,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildRightSection() {
//     return isEditMode
//         ? ProfileEditWidget(
//             initialName: userName,
//             initialEmail: userEmail,
//             initialPhone: userPhone,
//             initialAddress: userAddress,
//             onSave: (updatedData) {
//               setState(() {
//                 userName = updatedData['name']!;
//                 userEmail = updatedData['email']!;
//                 userPhone = updatedData['phone']!;
//                 userAddress = updatedData['address']!;
//                 isEditMode = false;
//               });
//             },
//             onCancel: () {
//               setState(() {
//                 isEditMode = false;
//               });
//             },
//             isShowAddress: false,
//           )
//         : ProfileDetailsWidget(
//             invoiceNumber: '#220615V5UTVXJ',
//             totalPayment: '₹79.97',
//             purchaseTime: '20 July 2026',
//             purchasedItems: [
//               {
//                 'name': 'Celery',
//                 'quantity': 'Quantity: 4 kg',
//                 'price': '₹72.40',
//                 'hasLowCarbonIcon': true,
//               },
//               {
//                 'name': 'Broad Beans',
//                 'quantity': 'Quantity: 1 kg',
//                 'price': '₹4.36',
//                 'hasLowCarbonIcon': false,
//               },
//             ],
//             paymentMethod: 'random@upi',
//             orderSummary: {
//               'Subtotal': '₹84.97',
//               'Discount': '-₹10.00',
//               'Subscription Benefit': '₹0.00',
//               'Delivery Fee': 'Free',
//               'Carbon Impact': '-₹5.00',
//             },
//             orderTotal: '₹79.97',
//           );
//   }
// }
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/controller/search/search_controller.dart';
import 'package:ege_main_app/customer/web/screen/address/customer_web_address_screen.dart';
import 'package:ege_main_app/customer/web/widgets/c_profile_details_widget.dart';
import 'package:ege_main_app/customer/web/widgets/c_profile_menu_Item_widget.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_profile_edit_widget.dart';
import 'package:ege_main_app/customer/web/widgets/c_web_profile_quick_action_item.dart';
import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_common_header_widget.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/common_web_footer.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../delivery/controller/profile/delivery_profile_controller.dart';
import '../../../../utils/app_texts.dart';
import '../../../mobile/screens/settings/notification/push_notification_screen.dart';
import '../notification/customer_web_notification_screen.dart';
import '../setting/customer_web_setting_screen.dart';

class CustomerWebProfileScreen extends StatefulWidget {
   CustomerWebProfileScreen({super.key, this.onTap, this.selectedMenuTitle});
     String? selectedMenuTitle;

  final void Function()? onTap;

  @override
  State<CustomerWebProfileScreen> createState() => _CustomerWebProfileScreenState();
}

class _CustomerWebProfileScreenState extends State<CustomerWebProfileScreen> {
  final ProfileController profileController = Get.put(ProfileController());
  final DeliveryProfileController controller = Get.put(DeliveryProfileController());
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
        return Scaffold(
          backgroundColor: AppColors.backGroundColor,
          body: SingleChildScrollView(
            child: Column(
              children: [
                CommonHeaderWidget(onPressed: (){
                  Get.to(CustomerWebManagePlanScreen(subscriptionId: '',));


                },),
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
                                    child: _buildLeftSection(onTap: (title) {
                                      setState(
                                          () => _selectedMenuTitle = title);
                                      print('sadfAdfa  $title');
                                    }, settingOnTap: (title) {
                                      setState(
                                          () => _selectedMenuTitle = title);
                                      print('sadfAdfa  $title');
                                    }, generalOnTap: (title) {
                                      setState(
                                          () => _selectedMenuTitle = title);
                                      print('sadfAdfa  $title');
                                    },profileController: profileController)),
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
                                            ? _buildRightSection()
                                            : SizedBox(),
                                        _selectedMenuTitle == "Account Setting"
                                            ?  Obx(() {
                                          final profile = profileController.profileData.value;
                                          final fName = profile?.firstName ?? '';
                                          final lName = profile?.lastName ?? '';
                                          final firstName = fName.isNotEmpty ? fName[0].toUpperCase() + fName.substring(1).toLowerCase() : '';
                                          final lastName = lName.isNotEmpty ? lName[0].toUpperCase() + lName.substring(1).toLowerCase() : '';

                                          final profileName = firstName.isNotEmpty && lastName.isNotEmpty
                                              ? '$firstName $lastName' : lastName.isNotEmpty ? firstName : AppTexts.loading;
                                          final profileImage = profileController.profileImageUrl.value;


                                          return ProfileEditWidget(
                                            profileImageUrl: profileImage,
                                                initialName: profileName,
                                                initialEmail: profile?.email??"",
                                                initialPhone: profile?.mobile??"",
                                                initialAddress: userAddress,
                                                isLoading: controller.isUpdateProfileLoading.value,
                                                onSave: (updatedData) {
                                              print(" profileController.profileImageFile.value ${ profileController.profileImageFile.value}");
                                                  controller.updateProfileData(
                                                    email: updatedData['email'] ?? "",
                                                    firstName: updatedData['name'] ?? "",
                                                    mobile: updatedData['phone'] ?? "",
                                                    profileImage: controller.profileImageFile.value,
                                                  );
                                                },
                                                onCancel: () {
                                                  setState(() {
                                                    isEditMode = false;
                                                  });
                                                },
                                                isShowAddress: false,
                                              );
                                            },)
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
      void Function(String settingtitle)? settingOnTap,required ProfileController profileController}) {

    return  Obx(() {

      final profile = profileController.profileData.value;
      final fName = profile?.firstName ?? '';
      final lName = profile?.lastName ?? '';
      final firstName = fName.isNotEmpty ? fName[0].toUpperCase() + fName.substring(1).toLowerCase() : '';
      final lastName = lName.isNotEmpty ? lName[0].toUpperCase() + lName.substring(1).toLowerCase() : '';

      String userNamee = firstName.isNotEmpty && lastName.isNotEmpty
          ? '$firstName $lastName' : lastName.isNotEmpty ? firstName : AppTexts.loading;
      userName =userNamee;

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
                        image: NetworkImage(
                            profileImage
                        ),
                          fit: BoxFit.cover
                      ),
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
                        label: profileController.quickActions[index]['label']!,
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
                        image: profileController.profileMenuItems[index]['icon'],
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
                        image: profileController.generalMenuItems[index]['icon'],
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
                        image: profileController.settingMenuItems[index]['icon'],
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
                      title: profileController.othersMenuItems[index]['title'],
                      onTap: profileController.othersMenuItems[index]['onTap'],
                      isLast:
                      index == profileController.othersMenuItems.length - 1,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },);
  }

  Widget _buildRightSection() {
    return isEditMode
        ? ProfileEditWidget(
            initialName: userName,
            initialEmail: userEmail,
            initialPhone: userPhone,
            initialAddress: userAddress,
            isLoading: false,
            onSave: (updatedData) {
              setState(() {
                userName = updatedData['name']!;
                userEmail = updatedData['email']!;
                userPhone = updatedData['phone']!;
                userAddress = updatedData['address']!;
                isEditMode = false;
              });
            },
            onCancel: () {
              setState(() {
                isEditMode = false;
              });
            },
            isShowAddress: false,
          )
        : ProfileDetailsWidget(
            invoiceNumber: '#220615V5UTVXJ',
            totalPayment: '₹79.97',
            purchaseTime: '20 July 2026',
            purchasedItems: [
              {
                'name': 'Celery',
                'quantity': 'Quantity: 4 kg',
                'price': '₹72.40',
                'hasLowCarbonIcon': true,
              },
              {
                'name': 'Broad Beans',
                'quantity': 'Quantity: 1 kg',
                'price': '₹4.36',
                'hasLowCarbonIcon': false,
              },
            ],
            paymentMethod: 'random@upi',
            orderSummary: {
              'Subtotal': '₹84.97',
              'Discount': '-₹10.00',
              'Subscription Benefit': '₹0.00',
              'Delivery Fee': 'Free',
              'Carbon Impact': '-₹5.00',
            },
            orderTotal: '₹79.97',
          );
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

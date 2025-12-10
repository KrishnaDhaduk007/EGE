// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/controller/get_help/f_get_help_controller.dart';
// import 'package:ege_main_app/farmer/controller/setting/setting_controller.dart';
// import 'package:ege_main_app/farmer/screen/notifications/farmer_notifications_screen.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
// import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class GetHelpScreen extends StatefulWidget {
//   const GetHelpScreen({super.key});
//
//   @override
//   State<GetHelpScreen> createState() => _GetHelpScreenState();
// }
//
// class _GetHelpScreenState extends State<GetHelpScreen> {
//   final TextEditingController searchController = TextEditingController();
//   final GetHelpController getHelpController = Get.put(GetHelpController());
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: FCommonAppBar(
//         fontSize: 18,
//         iconColor: AppColors.backGroundColor,
//         textColor: AppColors.backGroundColor,
//         // shadowColor: AppColors.borderColor,
//         backgroundColor: AppColors.pinkMagenta,
//         isAuth: true,
//         isWhiteLogo: true,
//       ),
//       backgroundColor: AppColors.pinkMagenta,
//       // backgroundColor: AppColors.borderColor,
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Spacing.height(20),
//             Center(
//               child: CommonText(
//                 text: 'Hi! How can we help?',
//                 fontSize: AppDimensions.fontLarge,
//                 fontWeight: FontWeight.bold,
//                 color: AppColors.backGroundColor,
//               ),
//             ),
//             Spacing.height(20),
//             Padding(
//               padding: AppDimensions.paddingAllMedium,
//               child: FCustomTextField(
//                 controller: searchController,
//                 hintText: 'Search for article...',
//                 fillColor: AppColors.backGroundColor,
//                 prefixIcon: Icons.search_sharp,
//                 fillColorCheck: true,
//                 focusedPrefixIconColor: AppColors.buttonColor,
//                 focusedBorderColor: Colors.transparent,
//                 keyboardType: TextInputType.name,
//               ),
//             ),
//             Spacing.height(30),
//             Container(
//               width: double.infinity,
//               color: AppColors.backGroundColor,
//               child: Padding(
//                 padding: AppDimensions.paddingAllMedium,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Spacing.height(10),
//                     CommonText(
//                       text: 'Getting started',
//                       fontSize: AppDimensions.fontLarge,
//                       fontWeight: AppFontWeights.bold,
//                     ),
//                     Spacing.height(20),
//                     Column(
//                       children: List.generate(
//                         getHelpController.gettingStartedList.length,
//                         (index) {
//                           var data = getHelpController.gettingStartedList[index];
//                           return Padding(
//                             padding: EdgeInsets.only(bottom: 20.h),
//                             child: index == 0
//                                 ? _buildSectionCard(
//                                     title: "${data["title"]}",
//                                     subtitle: "${data["subtitle"]}",
//                                     iconColor: AppColors.backGroundColor,
//                                     // iconColor: Colors.green,
//                                     color: AppColors.lightPinkMagentaBg,//Color(0xff55C790),
//                                     backgroundColor: AppColors.pinkMagenta,
//                                     titleColor: AppColors.backGroundColor,
//                                     subtitleColor: AppColors.lightXGreen,
//                                     image: "${data["image"]}",
//                                     textColor: Color(0xffFFD023))
//                                 : _buildSectionCard(
//                                     title: "${data["title"]}",
//                                     subtitle: "${data["subtitle"]}",
//                                     iconColor: AppColors.pinkMagenta,
//                                     // iconColor: Colors.green,
//                                     image: "${data["image"]}",
//                                   ),
//                           );
//                         },
//                       ),
//                     ),
//                     Spacing.height(25),
//                     CommonText(
//                       text: 'Selling on EGE',
//                       fontSize: AppDimensions.fontLarge,
//                       fontWeight: AppFontWeights.bold,
//                     ),
//                     Spacing.height(15),
//                     Column(
//                       children: List.generate(
//                         getHelpController.sellingOnEGEList.length,
//                         (index) {
//                           var data = getHelpController.sellingOnEGEList[index];
//                           return Padding(
//                             padding: EdgeInsets.only(bottom: 20.h),
//                             child: _buildSectionCard(
//                               title: "${data["title"]}",
//                               subtitle: "${data["subtitle"]}",
//                               // iconColor: Colors.green,
//                               iconColor: AppColors.pinkMagenta,
//                               image: "${data["image"]}",
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                     Spacing.height(25),
//                     CommonText(
//                       text: 'Manage',
//                       fontSize: AppDimensions.fontLarge,
//                       fontWeight: AppFontWeights.bold,
//                     ),
//                     Spacing.height(15),
//                     Column(
//                       children: List.generate(
//                         getHelpController.manageItems.length,
//                         (index) {
//                           var data = getHelpController.manageItems[index];
//                           return Padding(
//                             padding: EdgeInsets.only(bottom: 20.h),
//                             child: _buildSectionCard(
//                               title: "${data["title"]}",
//                               subtitle: "${data["subtitle"]}",
//                               iconColor: AppColors.pinkMagenta,
//                               image: "${data["image"]}",
//                               articleCount: data["articleCount"],
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSectionCard({
//     required String title,
//     required String subtitle,
//     required Color iconColor,
//     required String image,
//     Color? backgroundColor,
//     Color? color,
//     Color? titleColor,
//     Color? subtitleColor,
//     Color? textColor,
//     String? articleCount,
//   }) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: backgroundColor ?? AppColors.borderColor,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Spacing.height(12),
//           Container(
//             height: 64.h,
//             width: 64.w,
//             decoration: BoxDecoration(color: color ?? AppColors.backGroundColor, shape: BoxShape.circle),
//             child: Padding(
//               padding: const EdgeInsets.all(18.0),
//               child: getSvgImage(
//                 image,
//                 color: iconColor,
//               ),
//             ),
//           ),
//           Spacing.height(12),
//           CommonText(
//             text: title,
//             fontSize: AppDimensions.fontLarge,
//             fontWeight: AppFontWeights.bold,
//             color: titleColor ?? AppColors.buttonColor,
//           ),
//           Spacing.height(8),
//           CommonText(
//             text: subtitle,
//             fontSize: AppDimensions.fontMedium,
//             color: subtitleColor ?? AppColors.slateGray,
//             textAlign: TextAlign.center,
//           ),
//           Spacing.height(12),
//           CommonText(
//             text: articleCount ?? "10 Articles",
//             fontSize: AppDimensions.fontMedium,
//             fontWeight: AppFontWeights.bold,
//             color: textColor ?? AppColors.pinkMagenta,
//           ),
//           Spacing.height(12),
//         ],
//       ),
//     );
//   }
// }
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/controller/get_help/f_get_help_controller.dart';
import 'package:ege_main_app/farmer/models/get_help/f_get_help_model.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class FarmerGetHelpScreen extends StatefulWidget {
  const FarmerGetHelpScreen({super.key});

  @override
  State<FarmerGetHelpScreen> createState() => _FarmerGetHelpScreenState();
}

class _FarmerGetHelpScreenState extends State<FarmerGetHelpScreen> {
  final TextEditingController searchController = TextEditingController();
  final GetHelpController getHelpController = Get.put(GetHelpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FCommonAppBar(
        fontSize: 18,
        iconColor: AppColors.backGroundColor,
        textColor: AppColors.backGroundColor,
        backgroundColor: AppColors.pinkMagenta,
        isAuth: true,
        isWhiteLogo: true,
      ),
      backgroundColor: AppColors.backGroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
          Container(
            color: AppColors.pinkMagenta,
            child: Column(
              children: [
                Spacing.height(20),
                Center(
                  child: CommonText(
                    text: 'Hi! How can we help?',
                    fontSize: AppDimensions.fontLarge,
                    fontWeight: FontWeight.bold,
                    color: AppColors.backGroundColor,
                  ),
                ),
                Spacing.height(20),
                Padding(
                  padding: AppDimensions.paddingAllMedium,
                  child: FCustomTextField(
                    controller: searchController,
                    hintText: AppTexts.searchForArticle,
                    fillColor: AppColors.backGroundColor,
                    prefixIcon: Icons.search_sharp,
                    fillColorCheck: true,
                    focusedPrefixIconColor: AppColors.buttonColor,
                    focusedBorderColor: AppColors.transparent,
                    keyboardType: TextInputType.name,
                    onChanged: (value) {
                      getHelpController.searchQuery.value = value;
                      getHelpController.applyFilter();
                    },
                  ),
                ),
                Spacing.height(30),
              ],
            ),
          ),
            Container(
              width: double.infinity,
              color: AppColors.backGroundColor,
              child: Obx(() {

                if(getHelpController.isLoading.value) {
                  return SizedBox(
                    height: 100.h,
                      child: CommonLoader());
                }

                if (getHelpController.filteredGettingStartedList.isEmpty &&
                    getHelpController.filteredSellingOnEGEList.isEmpty &&
                    getHelpController.filteredManageItems.isEmpty) {
                  return Padding(
                    padding: AppDimensions.paddingAllMedium,
                    child: NoDataFound(message: "No results found"),
                  );
                }

                return Padding(
                  padding: AppDimensions.paddingAllMedium,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSection(
                        title: "Getting started",
                        list: getHelpController.filteredGettingStartedList,
                        // list: getHelpController.gettingStartedList,
                      ),
                      _buildSection(
                        title: "Selling on EGE",
                        list: getHelpController.filteredSellingOnEGEList,
                        // list: getHelpController.sellingOnEGEList,
                      ),
                      _buildSection(
                        title: "Manage",
                        list: getHelpController.filteredManageItems,
                        // list: getHelpController.manageItems,
                      ),
                    ],
                  ),
                );
              },),
            )
          ],
        ),
      )
    );
  }

  Widget _buildSection({
    required String title,
    required List<GetHelpModel> list,
  }) {

    if (list.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Spacing.height(10),
        CommonText(
          text: title,
          fontSize: AppDimensions.fontLarge,
          fontWeight: AppFontWeights.bold,
        ),
        Spacing.height(15),
        Column(
          children: List.generate(
            list.length,
                (index) {
              final data = list[index];
              return Padding(
                padding: EdgeInsets.only(bottom: 20.h),
                child: _buildSectionCard(
                  title: data.title,
                  subtitle: data.description,
                  iconColor: AppColors.pinkMagenta,
                  image: data.image,
                  articleCount: "${data.articleCount} Articles",
                ),
              );
            },
          ),
        ),
        Spacing.height(25),
      ],
    );
  }

  Widget _buildSectionCard({
    required String title,
    required String subtitle,
    required Color iconColor,
    required String image,
    Color? backgroundColor,
    Color? color,
    Color? titleColor,
    Color? subtitleColor,
    Color? textColor,
    String? articleCount,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.borderColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Spacing.height(12),
          Container(
            height: 64.h,
            width: 64.w,
            decoration: BoxDecoration(color: color ?? AppColors.backGroundColor, shape: BoxShape.circle),
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: getSvgImage(
                image,
                color: iconColor,
              ),
            ),
          ),
          Spacing.height(12),
          CommonText(
            text: title,
            fontSize: AppDimensions.fontLarge,
            fontWeight: AppFontWeights.bold,
            color: titleColor ?? AppColors.buttonColor,
          ),
          Spacing.height(8),
          CommonText(
            text: subtitle,
            fontSize: AppDimensions.fontMedium,
            color: subtitleColor ?? AppColors.slateGray,
            textAlign: TextAlign.center,
          ),
          Spacing.height(12),
          CommonText(
            text: articleCount ?? "0 Articles",
            fontSize: AppDimensions.fontMedium,
            fontWeight: AppFontWeights.bold,
            color: textColor ?? AppColors.pinkMagenta,
          ),
          Spacing.height(12),
        ],
      ),
    );
  }
}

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

class GetHelpScreen extends StatefulWidget {
  const GetHelpScreen({super.key});

  @override
  State<GetHelpScreen> createState() => _GetHelpScreenState();
}

class _GetHelpScreenState extends State<GetHelpScreen> {
  final TextEditingController searchController = TextEditingController();
  final GetHelpController getHelpController = Get.put(GetHelpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FCommonAppBar(
        fontSize: AppDimensions.fontXMedium + 2.sp,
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
                    text: AppTexts.hiHowCanWeHelp,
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
                  return Padding(padding: AppDimensions.paddingAllMedium, child: NoDataFound(message: AppTexts.noResults));}

                return Padding(
                  padding: AppDimensions.paddingAllMedium,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSection(
                        title: AppTexts.gettingStarted,
                        list: getHelpController.filteredGettingStartedList,
                        // list: getHelpController.gettingStartedList,
                      ),
                      _buildSection(
                        title: AppTexts.sellingOnEGE,
                        list: getHelpController.filteredSellingOnEGEList,
                        // list: getHelpController.sellingOnEGEList,
                      ),
                      _buildSection(
                        title: AppTexts.manage,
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
                  articleCount: "${data.articleCount} ${AppTexts.articles}",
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
            text: articleCount ?? "0 ${AppTexts.articles}",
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

// import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
// import 'package:ege_main_app/customer/widgets/common_text.dart';
// import 'package:ege_main_app/customer/widgets/constant_widget.dart';
// import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
// import 'package:ege_main_app/farmer/controller/refer_earn/farmer_referral_controller.dart';
// import 'package:ege_main_app/farmer/screen/product_details/farmer_product_details_screen.dart';
// import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
// import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import '../../background_container_screen.dart';
//
// class ReferEarnScreen extends StatefulWidget {
//   const ReferEarnScreen({super.key});
//
//   @override
//   State<ReferEarnScreen> createState() => _ReferEarnScreenState();
// }
//
// class _ReferEarnScreenState extends State<ReferEarnScreen> {
//   final FReferralController fReferralController = Get.put(FReferralController());
//
//   @override
//   void initState() {
//     super.initState();
//     fReferralController.getTotalReferralEarnings();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.gray,
//       appBar: FCommonAppBar(
//         shadowColor: AppColors.borderColor,
//         backgroundColor: AppColors.pinkMagenta, //AppColors.backGroundColor,
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: Icon(
//               Icons.menu,
//               color: AppColors.backGroundColor,
//             ),
//             onPressed: () {
//               Get.back();
//               // Scaffold.of(context).openDrawer();
//             },
//           ),
//         ),
//         title: '',
//       ),
//       drawer: const CommonDrawer(),
//       body: BackgroundContainer(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: AppDimensions.paddingAllXMedium,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CommonText(
//                   text: 'Refer & Earn',
//                   fontSize: AppDimensions.fontLarge,
//                   fontWeight: AppFontWeights.bold,
//                   color: AppColors.backGroundColor,
//                 ),
//                 Spacing.height(20),
//                 Container(
//                   padding: EdgeInsets.all(20.r),
//                   decoration: BoxDecoration(
//                     color: AppColors.backGroundColor,
//                     borderRadius: BorderRadius.circular(12.r),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       CommonText(
//                         text: 'Refer & Earn',
//                         fontSize: AppDimensions.fontLarge - 2,
//                         fontWeight: AppFontWeights.bold,
//                         color: AppColors.buttonColor,
//                       ),
//                       Spacing.height(4),
//                       CommonText(
//                         text: 'For every friend that you refer, You get £100 for free.',
//                         fontSize: AppDimensions.fontMedium,
//                         color: AppColors.slateGray,
//                         fontWeight: AppFontWeights.medium,
//                       ),
//                       Spacing.height(20),
//                       Container(
//                         width: double.infinity,
//                         decoration: BoxDecoration(
//                           border: Border.all(color: AppColors.borderColor),
//                           borderRadius: BorderRadius.circular(12.r),
//                         ),
//                         child: Padding(
//                           padding: EdgeInsets.all(12.0.r),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   CommonText(
//                                     text: 'Total refer earning',
//                                     fontSize: AppDimensions.fontMedium,
//                                     color: AppColors.slateGray,
//                                   ),
//                                   const Spacer(),
//                                   Icon(
//                                     Icons.info_outline,
//                                     color: Colors.grey[400],
//                                     size: 18,
//                                   ),
//                                 ],
//                               ),
//                               Spacing.height(6),
//                               Obx(() {
//                                 return CommonText(
//                                   text: "${fReferralController.totalReferralEarnings.value}",
//                                   fontSize: 22,
//                                   fontWeight: AppFontWeights.bold,
//                                 );
//                               },)
//                             ],
//                           ),
//                         ),
//                       ),
//                       Spacing.height(20),
//                       CommonButton(
//                         width: double.infinity,
//                         text: "Get Paid",
//                         fontSize: 13,
//                         backgroundColor: AppColors.pinkMagenta,
//                         onPressed: () {},
//                       ),
//                     ],
//                   ),
//                 ),
//                 Spacing.height(24),
//                 Container(
//                   padding: EdgeInsets.all(20.r),
//                   decoration: BoxDecoration(
//                     color: AppColors.backGroundColor,
//                     borderRadius: BorderRadius.circular(12.r),
//                     boxShadow: [
//                       BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1.r, blurRadius: 4.r, offset: Offset(0, 2),),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       CommonText(
//                         text: 'Refer easily via',
//                         fontSize: 18,
//                         fontWeight: AppFontWeights.bold,
//                       ),
//                       Spacing.height(10),
//                       CommonText(
//                         text: 'Your invite code',
//                         fontSize: AppDimensions.fontMedium,
//                         color: AppColors.slateGray,
//                       ),
//                       Spacing.height(12),
//                       Container(
//                         decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12.r),
//                             color: AppColors.gray),
//                         child: Padding(
//                           padding: AppDimensions.paddingAllMedium,
//                           child: Row(
//                             children: [
//                               Expanded(
//                                 child: CommonText(
//                                   text: 'KIJH76323HG',
//                                   fontSize: AppDimensions.fontXMedium,
//                                   fontWeight: AppFontWeights.medium,
//                                 ),
//                               ),
//                               GestureDetector(
//                                 onTap: () {
//                                   Clipboard.setData(
//                                       const ClipboardData(text: 'KIJH76323HG'));
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     const SnackBar(
//                                       content: Text(
//                                           'Invite code copied to clipboard'),
//                                       duration: Duration(seconds: 2),
//                                     ),
//                                   );
//                                 },
//                                 child: Icon(
//                                   Icons.copy,
//                                   color: Colors.grey[700],
//                                   size: 20,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       Spacing.height(16),
//                       CommonText(
//                         text: 'Or share via WhatsApp',
//                         fontSize: AppDimensions.fontMedium,
//                         color: AppColors.slateGray,
//                         fontWeight: AppFontWeights.medium,
//                       ),
//                       Spacing.height(12),
//                       CommonButton(
//                         width: double.infinity,
//                         text: "Share vie WhatsApp",
//                         fontSize: 13,
//                         backgroundColor: Color(0xff4DCD5B),
//                         icon: getSvgImage(
//                           "whatsApp.svg",
//                           width: 19,
//                           height: 19,
//                         ),
//                         onPressed: () {},
//                       ),
//                       Spacing.height(16),
//                       CommonText(
//                         text: 'Or Text Message',
//                         fontSize: AppDimensions.fontMedium,
//                         color: AppColors.slateGray,
//                         fontWeight: AppFontWeights.medium,
//                       ),
//                       Spacing.height(12),
//                       CommonButton(
//                         width: double.infinity,
//                         text: "Send Message",
//                         fontSize: 13,
//                         textColor: AppColors.buttonColor,
//                         backgroundColor: AppColors.gray,
//                         icon: getSvgImage(
//                           "send_message.svg",
//                           width: 19,
//                           height: 19,
//                         ),
//                         onPressed: () {},
//                       ),
//                     ],
//                   ),
//                 ),
//                 Spacing.height(24),
//                 Container(
//                   width: double.infinity,
//                   padding: EdgeInsets.all(20.r),
//                   decoration: BoxDecoration(
//                     color: AppColors.backGroundColor,
//                     borderRadius: BorderRadius.circular(12.r),
//                     boxShadow: [
//                       BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1.r, blurRadius: 4.r, offset:  Offset(0, 2),),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       CommonText(
//                         text: 'Referrer',
//                         fontSize: AppDimensions.fontXMedium + 2,
//                         fontWeight: AppFontWeights.bold,
//                       ),
//                       Spacing.height(10),
//                       Divider(color: AppColors.borderColor),
//                       Spacing.height(10),
//                       OrderSummaryRow(
//                         label: 'Name',
//                         value: 'Apr 24, 2025',
//                       ),
//                       Spacing.height(12),
//                       OrderSummaryRow(
//                         label: 'Email',
//                         value: 'xyz@gmail.com',
//                       ),
//                       Spacing.height(12),
//                       OrderSummaryRow(
//                         label: 'Mobile Number',
//                         value: '+1(111) 256 6998',
//                       ),
//                       Spacing.height(10),
//                       Divider(color: AppColors.borderColor),
//                       Spacing.height(10),
//                       OrderSummaryRow(
//                         label: 'Name',
//                         value: 'Apr 24, 2025',
//                       ),
//                       Spacing.height(12),
//                       OrderSummaryRow(
//                         label: 'Email',
//                         value: 'xyz@gmail.com',
//                       ),
//                       Spacing.height(12),
//                       OrderSummaryRow(
//                         label: 'Mobile Number',
//                         value: '+1(111) 256 6998',
//                       ),
//                       Spacing.height(10),
//                       Divider(color: AppColors.borderColor),
//                       Spacing.height(10),
//                       OrderSummaryRow(
//                         label: 'Name',
//                         value: 'Apr 24, 2025',
//                       ),
//                       Spacing.height(12),
//                       OrderSummaryRow(
//                         label: 'Email',
//                         value: 'xyz@gmail.com',
//                       ),
//                       Spacing.height(12),
//                       OrderSummaryRow(
//                         label: 'Mobile Number',
//                         value: '+1(111) 256 6998',
//                       ),
//                       Spacing.height(10),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:ege_main_app/customer/controller/profile/profile_controller.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/controller/refer_earn/farmer_referral_controller.dart';
import 'package:ege_main_app/farmer/models/refer_earn/f_referra_lInfo_model.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../background_container_screen.dart';
import '../product_details/farmer_product_details_screen.dart';

class FarmerReferEarnScreen extends StatefulWidget {
  const FarmerReferEarnScreen({super.key});

  @override
  State<FarmerReferEarnScreen> createState() => _FarmerReferEarnScreenState();
}

class _FarmerReferEarnScreenState extends State<FarmerReferEarnScreen> {
  final FReferralController fReferralController = Get.put(FReferralController());
  final ProfileController profileController = Get.put(ProfileController());

  // final List<ReferrerModel> referrers = [
  //   ReferrerModel(name: "John Doe", email: "john@gmail.com", mobile: "+1 (111) 256 6998"),
  //   ReferrerModel(name: "Jane Smith", email: "jane@gmail.com", mobile: "+1 (222) 123 4567"),
  //   ReferrerModel(name: "Alex Lee", email: "alex@gmail.com", mobile: "+1 (333) 789 6541"),
  // ];

  @override
  void initState() {
    super.initState();
    fReferralController.getReferralInfo();
    fReferralController.getReferralShareUrls();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray,
      appBar: FCommonAppBar(
        shadowColor: AppColors.borderColor,
        backgroundColor: AppColors.pinkMagenta,
        leading: IconButton(
          icon: Icon(Icons.menu, color: AppColors.backGroundColor),
          onPressed: () => Get.back(),
        ),
        title: '',
      ),
      drawer: const CommonDrawer(),
      body: BackgroundContainer(
        child: SingleChildScrollView(
          padding: AppDimensions.paddingAllXMedium,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(
                text: AppTexts.referAndEarn,
                fontSize: AppDimensions.fontLarge,
                fontWeight: AppFontWeights.black,
                color: AppColors.backGroundColor,
              ),
              Spacing.height(20),
              _buildEarningCard(),
              Spacing.height(24),
              _buildInviteCard(context),
              Spacing.height(24),
              _referrerFormSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEarningCard() {
    return _buildCardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitleText(AppTexts.referAndEarn),
          Spacing.height(4),
          CommonText(
            text: AppTexts.forEveryFriendThatYouRefer,
            fontSize: AppDimensions.fontMedium,
            color: AppColors.slateGray,
          ),
          Spacing.height(20),
          _buildTotalEarningBox(),
          Spacing.height(20),
        Obx(() {
          return CommonButton(
            width: double.infinity,
            text: AppTexts.getPaid,
            fontSize: 13,
            isLoading:fReferralController.isGetPaidLoading.value,
            backgroundColor: AppColors.pinkMagenta,
            onPressed: () {
              fReferralController.requestReferralPayout(amount: fReferralController.referralInfo.value?.data.user.totalEarnings ?? 0
              );
            },
          );
        },)
        ],
      ),
    );
  }

  Widget _buildTotalEarningBox() {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CommonText(text: AppTexts.totalReferEarning, fontSize: AppDimensions.fontMedium, color: AppColors.slateGray),
              const Spacer(),
              Icon(Icons.info_outline, color: Colors.grey[400], size: 18),
            ],
          ),
          Spacing.height(6),
          Obx(() {
            final user = fReferralController.referralInfo.value?.data.user;

            return CommonText(
              text: user != null ? "${user.totalEarnings}" : "0",
              // text: "${fReferralController.totalReferralEarnings.value}",
              fontSize: 22,
              fontWeight: AppFontWeights.bold,
            );
          },),
        ],
      ),
    );
  }

  Widget _buildInviteCard(BuildContext context) {
    // const inviteCode = 'KIJH76323HG';
    // final shareMessage = "Hey! Use my referral code $inviteCode and get rewards 🎉";

    return Obx(() {

      final shareUrlsData = fReferralController.shareUrls.value?.data;
      final user = fReferralController.referralInfo.value?.data.user;

      if (shareUrlsData == null || user == null) {
        return CommonLoader();
      }

      final inviteCode = user.referralCode;
      final shareMessage = shareUrlsData.message;

      return _buildCardContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitleText(AppTexts.referEasilyVia),
            Spacing.height(10),
            CommonText(text: AppTexts.yourInviteCode, fontSize: AppDimensions.fontMedium, color: AppColors.slateGray),
            Spacing.height(12),
            Container(
              padding: AppDimensions.paddingAllMedium,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: AppColors.gray,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: CommonText(
                      text: (profileController.profileData.value?.referralCode.isNotEmpty == true)
                          ? profileController.profileData.value!.referralCode
                          : fReferralController.referralInfo.value?.data.user.referralCode ?? "",
                      // text: inviteCode,
                      fontSize: AppDimensions.fontXMedium,
                      fontWeight: AppFontWeights.medium,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      openAppWithMessage(type: ShareType.copy, message: inviteCode);
                    },
                    child: Icon(Icons.copy, color: Colors.grey[700], size: 20),
                  ),
                ],
              ),
            ),
            Spacing.height(16),
            CommonText(text: AppTexts.orShareViaWhatsApp, fontSize: AppDimensions.fontMedium, color: AppColors.slateGray),
            Spacing.height(12),
            GestureDetector(
              onTap: () async {
                final uri = Uri.parse(shareUrlsData.whatsapp);
                if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
                throw Exception("Could not launch $uri");
                }
                openAppWithMessage(
                  message: shareMessage,
                  type: ShareType.whatsapp,
                  phoneNumber: shareUrlsData.whatsapp,
                  // phoneNumber: "9807864345",
                );
              },
              child: Container(
                width: double.infinity,
                height: 56.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: Color(0xFF4DCD5B),
                ),
                child: Row(
                  children: [
                    Spacing.width(14),
                    getSvgImage(ImagePath.whatsApp, width: 22.w, height: 22.h),
                    Spacing.width(12),
                    CommonText(
                      text: AppTexts.orShareViaWhatsApp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.backGroundColor,
                      fontSize: AppDimensions.fontMedium,
                    ),
                  ],
                ),
              ),
            ),
            Spacing.height(16),
            CommonText(text: AppTexts.orTextMessage, fontSize: AppDimensions.fontMedium, color: AppColors.slateGray),
            Spacing.height(12),
            GestureDetector(
              onTap: () async {
                final Uri smsUri = Uri.parse(shareUrlsData.sms);

                if (await canLaunchUrl(smsUri)) {
                  await launchUrl(smsUri);
                } else {
                  throw 'Could not launch $smsUri';
                }
                // openAppWithMessage(
                //   message: shareMessage,
                //   type: ShareType.sms,
                //   phoneNumber: shareUrlsData.sms,
                //   // phoneNumber: "9807864345",
                // );
              },
              child: Container(
                width: double.infinity,
                height: 56.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.gray,
                ),
                child: Row(
                  children: [
                    Spacing.width(14),
                    getSvgImage(ImagePath.sendMessage, width: 22.w, height: 22.h,color: AppColors.buttonColor),
                    Spacing.width(12),
                    CommonText(
                      text: AppTexts.sendMessage,
                      fontWeight: FontWeight.w700,
                      color: AppColors.buttonColor,
                      fontSize: AppDimensions.fontMedium,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    },);
  }

  Widget _referrerFormSection() {
    return _buildCardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitleText(AppTexts.referrer),
          Spacing.height(18),
          _buildFormField(AppTexts.fullName,AppTexts.fullName, controller:fReferralController.fullNameController ,
              validator: (v) => validateName(v, fieldName: AppTexts.fullName)),
          Spacing.height(20),
          _buildFormField(AppTexts.phoneNumber,AppTexts.mobileNumber,controller:fReferralController.phoneController,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(10)],
              validator: validateMobile),
          Spacing.height(20),
          _buildFormField(AppTexts.emailOptional, AppTexts.email,controller:fReferralController.emailController , validator: (email) {
            if (email == null || !isValidEmail(email, isRequired: false)) return AppTexts.pleaseEnterValidEmail;
            return null;
          }),
          Spacing.height(25),
         Obx(() {
           return  CommonButton(
             text: AppTexts.addUser,
             width: double.infinity,
             backgroundColor: AppColors.pinkMagenta,
             textColor: AppColors.backGroundColor,
             isLoading: fReferralController.isAddReferralLoading.value,
             onPressed: () {
               final fullName = fReferralController.fullNameController.text.trim();
               final mobile = fReferralController.phoneController.text.trim();
               final email = fReferralController.emailController.text.trim();
               // final password = fReferralController.passwordController.text.trim();

               if (fullName.isEmpty || mobile.isEmpty ) {
                 Constant().showCommonSnackBar(message: AppTexts.pleaseFillAllRequiredFields, isError: true);
                 return;
               }

               final parts = fullName.split(" ");
               final firstName = parts.isNotEmpty ? parts.first : "";
               final lastName = parts.length > 1 ? parts.sublist(1).join(" ") : "";

               final referralCode = profileController.profileData.value?.referralCode?.isNotEmpty == true
                   ? profileController.profileData.value!.referralCode!
                   : fReferralController.referralInfo.value?.data.user.referralCode ?? "";


               fReferralController.addReferrer(
                 referralCode: referralCode,
                 firstName: firstName,
                 lastName: lastName,
                 mobile: mobile,
                 email: email,
                 // password: password,
               );
             },
           );
         },),
          Spacing.height(18),
          Divider(color: AppColors.borderColor),
          Spacing.height(10),
          _buildTitleText(AppTexts.referrerList),
          Spacing.height(24),
          Obx(() {
            final referrals = fReferralController.referralInfo.value?.data.recentReferrals ?? [];

            if (referrals.isEmpty) {
              return NoDataFound(message: AppTexts.noReferralsYet);
            }

            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: referrals.length,
              separatorBuilder: (_, __) => Column(
                children: [Spacing.height(10), Divider(color: AppColors.borderColor), Spacing.height(10)],
              ),
              itemBuilder: (context, index) => _referrerList(referrals[index]),
            );
          })


        ],
      ),
    );
  }

  Widget _referrerList(RecentReferral referrer) {
    return Column(
      children: [
        OrderSummaryRow(label: AppTexts.name, value: referrer.referredUser.name, labelColor: AppColors.slateGray),
        Spacing.height(12),
        OrderSummaryRow(label: AppTexts.email, value: referrer.referredUser.email, labelColor: AppColors.slateGray),
        Spacing.height(12),
        OrderSummaryRow(label: AppTexts.phoneNumber, value: referrer.referredUser.mobile, labelColor: AppColors.slateGray),
      ],
    );
  }

  Widget _buildCardContainer({required Widget child}) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 4.r, offset: const Offset(0, 2))],
      ),
      child: child,
    );
  }

  Widget _buildTitleText(String text) {
    return CommonText(
      text: text,
      fontSize: AppDimensions.fontLarge - 4,
      color: AppColors.buttonColor,
      fontWeight: AppFontWeights.black,
    );
  }

  Widget _buildFormField(String label, String hint, {List<TextInputFormatter>? inputFormatters, TextEditingController? controller,
    String? Function(String?)? validator}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonText(text: label, fontSize: AppDimensions.fontMedium, color: AppColors.slateGray),
        Spacing.height(10),
        FCustomTextField(
          controller: controller,
          hintText: hint,
          inputFormatters: inputFormatters,
          fillColorCheck: true,
          fillColor: AppColors.gray,
          focusedBorderColor: AppColors.pinkMagenta,
          validator: validator,
          onChanged: (value) {},
        ),
      ],
    );
  }
}

class ReferrerModel {
  final String name;
  final String email;
  final String mobile;

  ReferrerModel({required this.name, required this.email, required this.mobile});
}
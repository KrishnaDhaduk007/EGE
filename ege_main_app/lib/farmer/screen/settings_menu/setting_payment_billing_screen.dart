import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/farmer/controller/payment/farmer_payment_controller.dart';
import 'package:ege_main_app/farmer/screen/transaction/farmer_transaction_screen.dart';
import 'package:ege_main_app/farmer/widgets/common_app_bar.dart';
import 'package:ege_main_app/farmer/widgets/common_drawer.dart';
import 'package:ege_main_app/farmer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../background_container_screen.dart';
import '../../controller/setting/setting_controller.dart';

// class SettingPaymentBillingScreen extends StatefulWidget {
//   const SettingPaymentBillingScreen({super.key});
//
//   @override
//   State<SettingPaymentBillingScreen> createState() => _SettingPaymentBillingScreenState();
// }
//
// class _SettingPaymentBillingScreenState extends State<SettingPaymentBillingScreen> {
//
//   final FSettingController fSettingController = Get.put(FSettingController());
//
// @override
//   void initState() {
//     super.initState();
//
//     fSettingController.getWithdrawalData();
//
// }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.gray,
//       appBar: FCommonAppBar(
//         shadowColor: AppColors.borderColor,
//         backgroundColor: AppColors.pinkMagenta,//backGroundColor,
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: Icon(
//               Icons.menu,
//               color: AppColors.backGroundColor,
//             ),
//             onPressed: () {
//               Scaffold.of(context).openDrawer();
//             },
//           ),
//         ),
//         title: '',
//
//         // actions: [
//         //   getSvgImage('mail.svg', color: AppColors.buttonColor),
//         //   Spacing.width(12),
//         //   InkWell(
//         //     onTap: () {
//         //       Get.to(FNotificationsScreen());
//         //     },
//         //     child: getSvgImage(
//         //       'notification.svg',
//         //       color: AppColors.buttonColor,
//         //       height: 20,
//         //       width: 20,
//         //     ),
//         //   ),
//         //   Spacing.width(12),
//         //   InkWell(
//         //     child: getAssetImage("avatar.png", height: 35, width: 35),
//         //     onTap: () {},
//         //   ),
//         //   Spacing.width(12),
//         // ],
//       ),
//       drawer: const CommonDrawer(),
//       body: BackgroundContainer(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: AppDimensions.paddingAllXMedium,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   decoration: BoxDecoration(
//                     color: AppColors.backGroundColor,
//                     borderRadius: BorderRadiusDirectional.circular(12),
//                   ),
//                   child: Padding(
//                     padding: EdgeInsets.all(16.r),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         CommonText(
//                           text: "Get Paid",//'Account Setting',
//                           fontSize: AppDimensions.fontLarge,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         Spacing.height(5),
//                         CommonText(
//                           text: "Direct to Local Bank (GBP) - Account ending in 3230",//'View and update your account details, profile, and more.',
//                           fontSize: AppDimensions.fontMedium,
//                           color: AppColors.slateGray,
//                           fontWeight: AppFontWeights.medium,
//                         ),
//                         Spacing.height(8),
//                         GestureDetector(
//                           onTap: () {},
//                           child: CommonText(
//                             text: 'View transaction history',
//                             fontSize: AppDimensions.fontMedium,
//                             fontWeight: AppFontWeights.bold,
//                             color: AppColors.pinkMagenta,
//                             decoration: TextDecoration.underline,
//                             decorationColor: AppColors.pinkMagenta,
//                           ),
//                         ),
//                         Spacing.height(32),
//                         Container(
//                           width: 178.w,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(color: AppColors.borderColor),
//                           ),
//                           child: Padding(
//                             padding: EdgeInsets.all(12.r),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   children: [
//                                     CommonText(
//                                       text: 'Available balance',
//                                       fontSize: AppDimensions.fontSmall,
//                                       color: AppColors.slateGray,
//                                       fontWeight: AppFontWeights.medium,
//                                     ),
//                                     Spacer(),
//                                     Icon(
//                                       Icons.info_outline,
//                                       size: 16,
//                                       color: AppColors.slateGray,
//                                     ),
//                                   ],
//                                 ),
//                                 Spacing.height(12),
//                                 CommonText(
//                                   text: '£45,289.00',
//                                   fontSize: AppDimensions.fontLarge,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                                 Spacing.height(8),
//                                 Row(
//                                   children: [
//                                     CommonText(
//                                       text: '+12.0% ',
//                                       fontSize: AppDimensions.fontSmall,
//                                       color: AppColors.pinkMagenta,
//                                       fontWeight: AppFontWeights.semiBold,
//                                     ),
//                                     CommonText(
//                                       text: 'from last month',
//                                       fontSize: AppDimensions.fontSmall,
//                                       color: AppColors.slateGray,
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                         Spacing.height(32),
//                         CommonText(
//                           text: 'Withdrawal Methods',
//                           fontSize: 18,
//                           fontWeight: AppFontWeights.bold,
//                         ),
//                         Spacing.height(8),
//                         CommonText(
//                           text: 'Direct to Local Bank (GBP) - Account ending in 3230',
//                           fontSize: AppDimensions.fontMedium,
//                           color: AppColors.slateGray,
//                           fontWeight: AppFontWeights.medium,
//                         ),
//                         Spacing.height(24),
//                         _buildBankOption(
//                           'Lloyds Bank(UK)',
//                           'Account ending in 3230',
//                           'Preferred',
//                           true,
//                         ),
//                         Spacing.height(15),
//                         _buildBankOption(
//                           'NatWest(UK)',
//                           'Account ending in 2056',
//                           'non-Preferred',
//                           false,
//                         ),
//                         Spacing.height(20),
//                         CommonButton(
//                           width: double.infinity,
//                           text: "Get Paid",
//                           fontSize: 13,
//                           backgroundColor: AppColors.lightPinkMagenta,
//                           // backgroundColor: AppColors.lightGreen,
//                           onPressed: () {
//                             fSettingController.postWithdrawalData();
//                           },
//                         ),
//                         Spacing.height(15),
//                         CommonButton(
//                           width: double.infinity,
//                           text: 'Add Method',
//                           backgroundColor: Colors.transparent,
//                           textColor: AppColors.pinkMagenta,
//                           borderColor: AppColors.pinkMagenta,
//                           onPressed: () {},
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBankOption(String bankName, String accountInfo, String tag, bool isPreferred) {
//     return Column(
//       children: [
//         Row(
//           children: [
//             // UK Flag Icon
//             getSvgImage("UK_flag.svg"),
//             Spacing.width(12),
//             CommonText(
//               text: bankName,
//               fontSize: AppDimensions.fontMedium,
//               fontWeight: AppFontWeights.semiBold,
//             ),
//             Spacing.height(12),
//
//             // Expanded(
//             //   child: Column(
//             //     crossAxisAlignment: CrossAxisAlignment.start,
//             //     children: [
//             //       CommonText(
//             //         text: bankName,
//             //         fontSize: AppDimensions.fontMedium,
//             //         fontWeight: FontWeight.w600,
//             //       ),
//             //       Spacing.height(4),
//             //       CommonText(
//             //         text: accountInfo,
//             //         fontSize: AppDimensions.fontXMedium,
//             //         color: AppColors.slateGray,
//             //       ),
//             //     ],
//             //   ),
//             // ),
//             // Container(
//             //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//             //   decoration: BoxDecoration(
//             //     color: isPreferred ? Colors.green[100] : Colors.orange[100],
//             //     borderRadius: BorderRadius.circular(12),
//             //   ),
//             //   child: CommonText(
//             //     text: tag,
//             //     fontSize: AppDimensions.fontXMedium,
//             //     color: isPreferred ? AppColors.slateGray : AppColors.lightOrange,
//             //     fontWeight: FontWeight.w500,
//             //   ),
//             // ),
//           ],
//         ),
//         Spacing.height(12),
//         Divider(
//           color: AppColors.borderColor,
//         ),
//         Spacing.height(12),
//         Row(
//           children: [
//             CommonText(
//               text: accountInfo,
//               fontSize: 13,
//               color: AppColors.slateGray,
//               fontWeight: AppFontWeights.medium,
//             ),
//             Spacer(),
//             Container(
//               padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.r),
//               decoration: BoxDecoration(
//                 color: isPreferred ? AppColors.mediumGreen : Colors.orange[100],
//                 borderRadius: BorderRadius.circular(8.r),
//               ),
//               child: CommonText(
//                 text: tag,
//                 fontSize: AppDimensions.fontMedium,
//                 color: isPreferred ? AppColors.pinkMagenta : AppColors.lightOrange,
//                 fontWeight: AppFontWeights.medium,
//               ),
//             ),
//           ],
//         ),
//         Spacing.height(15),
//         Divider(
//           color: AppColors.borderColor,
//         ),
//       ],
//     );
//   }
// }
class SettingPaymentBillingScreen extends StatefulWidget {
  const SettingPaymentBillingScreen({super.key});

  @override
  State<SettingPaymentBillingScreen> createState() =>
      _SettingPaymentBillingScreenState();
}

class _SettingPaymentBillingScreenState extends State<SettingPaymentBillingScreen> {
  final FSettingController fSettingController = Get.put(FSettingController());
  final PaymentController paymentController = Get.put(PaymentController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initData();
    });
  }

  initData() {
    fSettingController.getWithdrawalData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray,
      appBar: FCommonAppBar(
        shadowColor: AppColors.borderColor,
        backgroundColor: AppColors.pinkMagenta,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu, color: AppColors.backGroundColor),
            onPressed:() {
              Get.back();
            },
            // onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: '',
      ),
      drawer: const CommonDrawer(),
      body: BackgroundContainer(
        child: Padding(
          padding: AppDimensions.paddingAllXMedium,
          child: Obx(() {
            if (fSettingController.isPaymentBillingLoading.value) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.pinkMagenta),
              );
            }

            final preferred = fSettingController.preferredMethod.value;
            final balance = fSettingController.availableBalance.value;
            final growth = fSettingController.growthRate.value;

            // print('Preferred Bank: ${preferred?.bankName}');
            // print('Account Ending: ${preferred?.accountEnding}');
            // print('Available Balance: ₹$balance');
            // print('Growth Rate: $growth');

            return RefreshIndicator(
              onRefresh: () async {
                initData();
              },
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.backGroundColor,
                        borderRadius: BorderRadiusDirectional.circular(12),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(16.r),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonText(
                              text: AppTexts.getPaid,
                              fontSize: AppDimensions.fontLarge,
                              fontWeight: FontWeight.bold,
                            ),
                            Spacing.height(5),
                            CommonText(
                              text: preferred != null
                                  ? "${preferred.bankName} - ${AppTexts.accountEndingIn} ${preferred.accountEnding}"
                                  : AppTexts.loading,
                              fontSize: AppDimensions.fontMedium,
                              color: AppColors.slateGray,
                              fontWeight: AppFontWeights.medium,
                            ),
                            Spacing.height(8),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => FarmerTransactionScreen());
                              },
                              child: CommonText(
                                text: AppTexts.viewTransactionHistory,
                                fontSize: AppDimensions.fontMedium,
                                fontWeight: AppFontWeights.bold,
                                color: AppColors.pinkMagenta,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.pinkMagenta,
                              ),
                            ),
                            Spacing.height(32),
                            _buildBalanceBox(balance, growth),
                            Spacing.height(32),
                            CommonText(
                              text: AppTexts.withdrawalMethods,
                              fontSize: 18,
                              fontWeight: AppFontWeights.bold,
                            ),
                            Spacing.height(8),
                            if (preferred != null)
                              CommonText(
                                  text: '${preferred.bankName} - ${AppTexts.accountEndingIn} ${preferred.accountEnding}',
                                  fontSize: AppDimensions.fontMedium,
                                  color: AppColors.slateGray,
                                  fontWeight: AppFontWeights.medium),
                            Spacing.height(24),
                            ...fSettingController.withdrawalMethods.map(
                              (method) => _buildBankOption(
                                method.bankName,
                                '${AppTexts.accountEndingIn} ${method.accountEnding}',
                                method.isPreferred ? AppTexts.preferred : AppTexts.nonPreferred,
                                method.isPreferred,
                              ),
                            ),
                            Spacing.height(20),
                            CommonButton(
                              width: double.infinity,
                              text: AppTexts.getPaid,
                              fontSize: 13,
                              backgroundColor: AppColors.lightPinkMagenta,
                              onPressed: () {
                                // fSettingController.postWithdrawalData();

                                // final amount = (double.tryParse(fSettingController.availableBalance.value) ?? 0) * 100;

                                paymentController.openCheckout(
                                  amount: 50000,
                                  name: "Test User",
                                  email: "test@demo.com",
                                  contact: "9876543210",
                                );
                              },
                            ),
                            Spacing.height(15),
                            CommonButton(
                              width: double.infinity,
                              text: AppTexts.addMethod,
                              backgroundColor: Colors.transparent,
                              textColor: AppColors.pinkMagenta,
                              borderColor: AppColors.pinkMagenta,
                              onPressed: () {
                                _showAddMethodBottomSheet(context);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildBalanceBox(String balance, String growthRate) {
    return Container(
      width: 185.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CommonText(
                  text: AppTexts.availableBalance,
                  fontSize: AppDimensions.fontSmall,
                  color: AppColors.slateGray,
                  fontWeight: AppFontWeights.medium,
                ),
                Spacer(),
                Icon(Icons.info_outline, size: 16, color: AppColors.slateGray),
              ],
            ),
            Spacing.height(12),
            CommonText(
              text: '£$balance',
              fontSize: AppDimensions.fontLarge,
              fontWeight: FontWeight.bold,
            ),
            Spacing.height(8),
            Row(
              children: [
                CommonText(
                  text: '$growthRate ',
                  fontSize: AppDimensions.fontSmall-2.sp,
                  color: AppColors.pinkMagenta,
                  fontWeight: AppFontWeights.semiBold,
                ),
                CommonText(
                  text: AppTexts.fromLastMonth,
                  fontSize: AppDimensions.fontSmall-2.sp,
                  color: AppColors.slateGray,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBankOption(
    String bankName,
    String accountInfo,
    String tag,
    bool isPreferred,
  ) {
    return Column(
      children: [
        Row(
          children: [
            getSvgImage("UK_flag.svg"),
            Spacing.width(12),
            CommonText(
              text: bankName,
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.semiBold,
            ),
          ],
        ),
        Spacing.height(12),
        Divider(color: AppColors.borderColor),
        Spacing.height(12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CommonText(
                text: accountInfo,
                fontSize: AppDimensions.fontMedium,
                color: AppColors.slateGray,
                fontWeight: AppFontWeights.medium,
              ),
            ),
            SizedBox(width: 8.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.r),
              decoration: BoxDecoration(
                color: isPreferred ? AppColors.softPinkBackground : AppColors.lightOrangeBg,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: CommonText(
                text: tag,
                fontSize: AppDimensions.fontMedium,
                color: isPreferred ? AppColors.pinkMagenta : AppColors.mediumOrange,
                fontWeight: AppFontWeights.semiBold,
              ),
            ),
          ],
        ),
        Spacing.height(15),
        Divider(color: AppColors.borderColor),
      ],
    );
  }

  void _showAddMethodBottomSheet(BuildContext context) {
    final TextEditingController bankNameCtrl = TextEditingController();
    final TextEditingController accountEndingCtrl = TextEditingController();
    final TextEditingController upiCtrl = TextEditingController();

    RxString selectedMethod = AppTexts.bank.obs;
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    RxBool isFormValid = false.obs;

    // Helper to update button state
    void updateFormValidity() {
      if (selectedMethod.value == AppTexts.bank) {
        isFormValid.value = bankNameCtrl.text.trim().isNotEmpty && accountEndingCtrl.text.trim().length == 4;
      } else {
        isFormValid.value = upiCtrl.text.trim().isNotEmpty && RegExp(r'^[\w.-]+@[\w]+$').hasMatch(upiCtrl.text.trim());
      }
    }

    bankNameCtrl.addListener(updateFormValidity);
    accountEndingCtrl.addListener(updateFormValidity);
    upiCtrl.addListener(updateFormValidity);
    selectedMethod.listen((_) => updateFormValidity());

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.backGroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            top: 20.h,
            bottom: MediaQuery.of(context).viewInsets.bottom + 30,
          ),
          child: Obx(() {
            return SingleChildScrollView(
              child: Form(
                key: formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40.w,
                        height: 4.h,
                        decoration: BoxDecoration(
                          color: AppColors.slateGray,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),
                    ),
                    Spacing.height(12),
                    CommonText(
                      text: AppTexts.addWithdrawalMethod,
                      fontSize: AppDimensions.fontXMedium,
                      color: AppColors.buttonColor,
                      fontWeight: AppFontWeights.bold,
                    ),
                    Spacing.height(16),
                    Row(
                      children: [
                        ChoiceChip(
                          checkmarkColor: AppColors.buttonColor,
                          label: CommonText(
                            text: AppTexts.bankTransfer,
                            fontSize: AppDimensions.fontMedium,
                            color: AppColors.buttonColor,
                            fontWeight: AppFontWeights.semiBold,
                          ),
                          selected: selectedMethod.value == AppTexts.bank,
                          onSelected: (_) => selectedMethod.value = AppTexts.bank,
                        ),
                        Spacing.width(10),
                        ChoiceChip(
                          checkmarkColor: AppColors.buttonColor,
                          label: CommonText(
                            text: AppTexts.upi,
                            fontSize: AppDimensions.fontMedium,
                            color: AppColors.buttonColor,
                            fontWeight: AppFontWeights.semiBold,
                          ),
                          selected: selectedMethod.value == AppTexts.upi,
                          onSelected: (_) => selectedMethod.value = AppTexts.upi,
                        ),
                      ],
                    ),
                    Spacing.height(20),
                    if (selectedMethod.value == AppTexts.bank) ...[
                      FCustomTextField(
                        controller: bankNameCtrl,
                        hintText: AppTexts.bankName,
                        keyboardType: TextInputType.text,
                        borderColor: AppColors.lightGray,
                        focusedBorderColor: AppColors.pinkMagenta,
                        fillColor: AppColors.gray,
                        fillColorCheck: true,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return AppTexts.bankNameIsRequired;
                          }
                          return null;
                        },
                      ),
                      Spacing.height(12),
                      FCustomTextField(
                        controller: accountEndingCtrl,
                        hintText: AppTexts.accountNumberLast4Digits,
                        keyboardType: TextInputType.number,
                        borderColor: AppColors.lightGray,
                        focusedBorderColor: AppColors.pinkMagenta,
                        fillColor: AppColors.gray,
                        fillColorCheck: true,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return AppTexts.accountEndingIsRequired;
                          }
                          if (value.trim().length != 4) {
                            return AppTexts.enterLast4DigitsOnly;
                          }
                          return null;
                        },
                      ),
                    ],
                    if (selectedMethod.value == AppTexts.upi) ...[
                      FCustomTextField(
                        controller: upiCtrl,
                        hintText: AppTexts.enterYourUPIID,
                        keyboardType: TextInputType.text,
                        borderColor: AppColors.lightGray,
                        focusedBorderColor: AppColors.pinkMagenta,
                        fillColor: AppColors.gray,
                        fillColorCheck: true,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return AppTexts.uPIIDIsRequired;
                          }
                          if (!RegExp(r'^[\w.-]+@[\w]+$').hasMatch(value.trim())) {
                            return AppTexts.enterValidUPIID;
                          }
                          return null;
                        },
                      ),
                    ],
                    Spacing.height(20),
                    Obx(() => CommonButton(
                      width: double.infinity,
                      text: AppTexts.getPaid,
                      fontSize: AppDimensions.fontMedium,
                      backgroundColor: isFormValid.value
                          ? AppColors.pinkMagenta
                          : AppColors.lightPinkMagenta,
                      onPressed:
                          () {
                        if(isFormValid.value){
                        if (selectedMethod.value == AppTexts.bank) {
                          final body = {
                            "bankName": bankNameCtrl.text.trim(),
                            "accountEnding": accountEndingCtrl.text.trim(),
                            "isPreferred": false,
                            "balance": double.tryParse(fSettingController.availableBalance.value) ?? 0.0,
                          };
                          fSettingController.postWithdrawalData(body);
                        } else {
                          final body = {
                            "bankName": AppTexts.upi,
                            "accountEnding": upiCtrl.text.trim(),
                            "isPreferred": false,
                            "balance": double.tryParse(fSettingController.availableBalance.value) ?? 0.0,
                          };
                          fSettingController.postWithdrawalData(body);
                        }
                        Navigator.pop(context);
                        }
                      } // Disabled
                    )),
                  ],
                ),
              ),
            );
          }),
        );
      },
    );
  }
}

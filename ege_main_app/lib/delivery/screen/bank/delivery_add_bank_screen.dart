import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/custom_text_field_widget.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/delivery/controller/bank/delivery_bank_controller.dart';
import 'package:ege_main_app/delivery/model/bank_account/delivery_bank_model.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
import 'package:ege_main_app/widgets/no_data/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddBankScreen extends StatefulWidget {
  const AddBankScreen({super.key});

  @override
  State<AddBankScreen> createState() => _AddBankScreenState();
}

class _AddBankScreenState extends State<AddBankScreen> {
  final AddBankController addBankController = Get.put(AddBankController());
  final _formKey = GlobalKey<FormState>();
  final _formSheetKey = GlobalKey<FormState>();

  @override
  void initState() {

    initData();
    super.initState();
  }

  initData() {
    addBankController.getBankAccounts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        leading: InkWell(
          splashColor: Colors.transparent,
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        showGradient: true,
        title: AppTexts.addBank,
        actions: [],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
          child: Column(
            children: [
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(child: _selectBankDropdown()),
                        Spacing.width(12),
                        Expanded(
                          child: CustomTextField(
                            controller: addBankController.ifscController,
                            hintText: AppTexts.iFSCCode,
                            hintStyle: TextStyle(color: AppColors.slateGrayDark),
                            prefixIconColor: AppColors.backGroundColor,
                            focusedBorderColor: AppColors.pinkMagenta,
                            borderColor: AppColors.lightGray,
                            focusedPrefixIconColor: AppColors.backGroundColor,
                            keyboardType: TextInputType.text,
                            validator: validateIfsc,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                              LengthLimitingTextInputFormatter(11),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Spacing.height(16),
                    CustomTextField(
                      controller: addBankController.accountHolderController,
                      hintText: AppTexts.accountHolderName,
                      hintStyle: TextStyle(color: AppColors.slateGrayDark),
                      prefixIconColor: AppColors.backGroundColor,
                      focusedPrefixIconColor: AppColors.backGroundColor,
                      borderColor: AppColors.lightGray,
                      focusedBorderColor: AppColors.pinkMagenta,
                      keyboardType: TextInputType.text,
                      validator: (value) => validateName(value, fieldName: AppTexts.accountHolderName),
                    ),
                    Spacing.height(16),
                    CustomTextField(
                      controller: addBankController.accountNumberController,
                      hintText: AppTexts.accountNumber,
                      hintStyle: TextStyle(color: AppColors.slateGrayDark),
                      prefixIconColor: AppColors.backGroundColor,
                      borderColor: AppColors.lightGray,
                      focusedBorderColor: AppColors.pinkMagenta,
                      focusedPrefixIconColor: AppColors.backGroundColor,
                      keyboardType: TextInputType.number,
                      validator: validateAccountNumber,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(18),
                      ],
                    ),
                    Spacing.height(16),
                    Obx(() => CommonButton(
                      width: double.infinity,
                      text: AppTexts.addBankAccount,
                      backgroundColor: AppColors.pinkMagenta,
                      isLoading: addBankController.isAddBankLoading.value,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          addBankController.addBankAccount();
                        }
                      },
                    )),
                  ],
                ),
              ),
              Spacing.height(24),
              Obx(() {
                if (addBankController.isLoadingBanks.value) {
                  return CommonLoader();
                }
                if (addBankController.bankAccounts.isEmpty) {
                  return NoDataFound(message: AppTexts.noBankSAccountsFound);
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: 14.h),
                      child: CommonText(
                        text: "${AppTexts.bankAccounts}:",
                        fontSize: AppDimensions.fontXMedium,
                        fontWeight: AppFontWeights.bold,
                        color: AppColors.buttonColor,
                      ),
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: addBankController.bankAccounts.length,
                      itemBuilder: (context, index) {
                        final bank = addBankController.bankAccounts[index];
                        return Padding(
                          padding: EdgeInsets.only(bottom: 10.0.h),
                          child: Card(
                            color: AppColors.backGroundColor,
                            shadowColor: AppColors.blackColor,
                            elevation: 6,
                            // margin: EdgeInsets.symmetric(vertical: 8.h),
                            child: ListTile(
                              title: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  CommonText(
                                    text: bank.bankName,
                                    fontSize: AppDimensions.fontXMedium,
                                    fontWeight: AppFontWeights.bold,
                                    color: AppColors.buttonColor,
                                  ),
                                  InkWell(
                                    child: Icon(Icons.edit, color: AppColors.pinkMagenta,size: 24.sp),
                                    onTap: () {
                                      openEditBankSheet(bank);

                                      // addBankController.updateBankAccount(bank.id);
                                    },
                                  ),
                                ],
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Spacing.height(8),
                                  Row(
                                    children: [
                                      CommonText(
                                        text: "${AppTexts.accountHolder}: ",
                                        fontSize: AppDimensions.fontSmall,
                                        fontWeight: AppFontWeights.semiBold,
                                        color: AppColors.buttonColor,
                                      ),
                                      Expanded(
                                        child: CommonText(
                                          text: bank.accountHolderName,
                                          fontSize: AppDimensions.fontSmall,
                                          fontWeight: AppFontWeights.bold,
                                          color: AppColors.slateGray,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      CommonText(
                                        text: "${AppTexts.ifsc}: ",
                                        fontSize: AppDimensions.fontSmall,
                                        fontWeight: AppFontWeights.semiBold,
                                        color: AppColors.buttonColor,
                                      ),
                                      Expanded(
                                        child: CommonText(
                                          text: bank.ifscCode,
                                          fontSize: AppDimensions.fontSmall,
                                          fontWeight: AppFontWeights.bold,
                                          color: AppColors.slateGray,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      CommonText(
                                        text: "${AppTexts.accountNumber}: ",
                                        fontSize: AppDimensions.fontSmall,
                                        fontWeight: AppFontWeights.semiBold,
                                        color: AppColors.buttonColor,
                                      ),
                                      Expanded(
                                        child: CommonText(
                                          text: bank.accountNumber,
                                          fontSize: AppDimensions.fontSmall,
                                          fontWeight: AppFontWeights.bold,
                                          color: AppColors.slateGray,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      CommonText(
                                        text: "${AppTexts.createdAt}: ",
                                        fontSize: AppDimensions.fontSmall,
                                        fontWeight: AppFontWeights.semiBold,
                                        color: AppColors.buttonColor,
                                      ),
                                      Expanded(
                                        child: CommonText(
                                          text: DateFormat('dd MMM yyyy, hh:mm a').format(bank.createdAt),
                                          fontSize: AppDimensions.fontSmall,
                                          fontWeight: AppFontWeights.bold,
                                          color: AppColors.slateGray,
                                        ),
                                      ),
                                      InkWell(
                                        child: Icon(Icons.delete, color: AppColors.alertRed),
                                        onTap: () {
                                          addBankController.deleteBankAccount(bank.id);
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                              // trailing: Text(bank.accountNumber),
                          ),
                        );
                      },
                    ).paddingOnly(bottom: 30.h),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _selectBankDropdown() {
    return Obx(() => Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 3.h),
      decoration: BoxDecoration(
          color: AppColors.backGroundColor,
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(color: AppColors.lightGray, width: 1.5.w)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          hint: CommonText(
            text: AppTexts.selectBank,
            fontSize: AppDimensions.fontMedium ,
            fontWeight: AppFontWeights.medium ,
            color: AppColors.buttonColor,
          ),
          value: addBankController.selectedBank.value.isEmpty ? null : addBankController.selectedBank.value,
          items: ["HDFC", "SBI", "ICICI", "Axis"]
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (value) {
            if (value != null) {
              addBankController.updateSelectedBank(value);
            }
          },
          isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down, color: AppColors.slateGrayDark),
        ),
      ),
    ));
  }

  void openEditBankSheet(GetBankAccountModel bank) {
    // addBankController.setBankDataForEdit(bank);

    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.backGroundColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Form(
          key: _formSheetKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                Text(
                  AppTexts.editBankAccount,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.buttonColor,
                  ),
                ),
                Spacing.height(16),
                _selectBankDropdown(),
                Spacing.height(16),
                CustomTextField(
                  controller: addBankController.ifscController,
                  hintText: AppTexts.iFSCCode,
                  validator: validateIfsc,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                    LengthLimitingTextInputFormatter(11),
                  ],
                ),
                Spacing.height(16),
                CustomTextField(
                  controller: addBankController.accountHolderController,
                  hintText: AppTexts.accountHolderName,
                  validator: (value) =>
                      validateName(value, fieldName: AppTexts.accountHolderName),
                ),
                Spacing.height(16),
                CustomTextField(
                  controller: addBankController.accountNumberController,
                  hintText: AppTexts.accountNumber,
                  validator: validateAccountNumber,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(18),
                  ],
                ),
                Spacing.height(20),
                Obx(() => CommonButton(
                  width: double.infinity,
                  text: AppTexts.updateBankAccount,
                  backgroundColor: AppColors.pinkMagenta,
                  isLoading: addBankController.isUpdateBankLoading.value,
                  onPressed: () {
                    if (_formSheetKey.currentState!.validate()) {
                      addBankController.updateBankAccount(bank.id);
                      Get.back();
                    }
                  },
                )),
              ],
            ),
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

}

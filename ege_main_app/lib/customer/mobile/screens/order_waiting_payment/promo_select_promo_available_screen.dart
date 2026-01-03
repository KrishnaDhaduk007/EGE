import 'package:ege_main_app/customer/controller/check_out/check_out_controller.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_app_bar.dart';
import 'package:ege_main_app/customer/widgets/common_button_widget.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../customer/models/coupon/get_coupon.dart';

class PromoCodeSelectScreen extends StatefulWidget {
  final double orderAmount;
  const PromoCodeSelectScreen({super.key, required this.orderAmount});

  @override
  State<PromoCodeSelectScreen> createState() => _PromoCodeSelectScreenState();
}

class _PromoCodeSelectScreenState extends State<PromoCodeSelectScreen> {
  final CheckOutController checkOutController = Get.put(CheckOutController());

  bool isLoading = false;
  bool showResults = false;
  List<String> searchResults = [];
  String? selectedPromoCode;
  Rxn<Coupon> selectedCoupon = Rxn<Coupon>();

  // Sample promo codes - Replace with your actual data source
  List<String> availablePromoCodes = [
    'SAVE10',
    'DISCOUNT20',
    'MMXX50',
    'WELCOME25',
    'FIRST15',
    'SUMMER30',
  ];

  void searchPromoCodes(String query) async {
    if (query.isEmpty) {
      setState(() {
        showResults = false;
        searchResults.clear();
      });
      return;
    }

    setState(() {
      isLoading = true;
      showResults = true;
    });

    await Future.delayed(Duration(milliseconds: 500));

    List<String> results = availablePromoCodes.where((code) => code.toLowerCase().contains(query.toLowerCase())).toList();

    setState(() {
      isLoading = false;
      searchResults = results;
    });
  }

  // bool _showKeyboard = false;
  void selectPromoCode(String promoCode) {
    setState(() {
      selectedPromoCode = promoCode;
      checkOutController.promoCodeController.text = promoCode;
      showResults = false;
    });
  }


  @override
  void initState() {
    checkOutController.getCoupon(widget.orderAmount);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: CommonAppBar(
        title: "Promo Code",
        showGradient: true,
        leading: InkWell(
          onTap: () => Get.back(),
          child: const Icon(Icons.arrow_back, color: AppColors.buttonColor),
        ),
        actions: [],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: AppDimensions.paddingAllXMedium,
              child: Column(
                children: [
                  SizedBox(
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 55,
                            decoration: BoxDecoration(
                              color:AppColors.backGroundColor,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: Colors.grey.shade300,
                                width: 1,
                              ),
                            ),
                            child: TextField(
                              controller: checkOutController.promoCodeController,
                              keyboardType: TextInputType.text,
                              onChanged: (value) {
                                searchPromoCodes(value);
                              },
                              decoration: InputDecoration(
                                hintText: AppTexts.enterPromoCode,
                                hintStyle: TextStyle(
                                  color: Colors.grey.shade500,
                                  fontSize: 16,
                                ),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 15,
                                ),
                                suffixIcon: isLoading
                                    ? Padding(
                                        padding: EdgeInsets.all(12),
                                        child: SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor: AlwaysStoppedAnimation<Color>(
                                              Colors.grey.shade600,
                                            ),
                                          ),
                                        ),
                                      )
                                    : Icon(
                                        Icons.search,
                                        color: Colors.grey.shade500,
                                      ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        if (showResults)
                          CommonButton(
                            text:AppTexts.use,
                            width: 100.w,
                            // height: 50,
                            onPressed: () {},
                          ),
                        // ElevatedButton(
                        //   onPressed: () {},
                        //   style: ElevatedButton.styleFrom(
                        //     backgroundColor: const Color(0xFF1A2B4C),
                        //     shape: RoundedRectangleBorder(
                        //       borderRadius: BorderRadius.circular(25),
                        //     ),
                        //     padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                        //   ),
                        //   child: const Text(
                        //     'Use',
                        //     style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                  Spacing.height(30),
                  Obx(() {
                    final couponsData = checkOutController.getCouponsData.value;
                    
                    if (checkOutController.isGetCouponLoading.value) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    
                    if (couponsData == null || couponsData.coupons.isEmpty) {
                      return Center(
                        child: Text(
                          "No Coupon Code",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      );
                    }
                    
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: couponsData.coupons.length,
                      itemBuilder: (context, index) {
                        final promo = couponsData.coupons[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _buildPromoCard(
                            onTap: (){
                              selectedCoupon.value = promo;
                              checkOutController.selectedPromoIndex = index;
                             },
                            index: index,
                            icon:  "money.svg",
                            title: promo.discountType,
                            discount: promo.code ,
                            validity: promo.description,
                            isSelected: selectedCoupon.value?.code == promo.code,
                          ),
                        );
                      },
                    );
                  }),
                ],
              ),
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              // height: 50,
              padding: AppDimensions.paddingAllLarge,
              color: AppColors.backGroundColor,
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonText(
                        text: AppTexts.discount,
                        fontSize: AppDimensions.fontSmall,
                        color: AppColors.blueLightGray,
                      ),
                      const SizedBox(height: 4),
                      Obx(() => CommonText(
                        text: selectedCoupon.value != null 
                          ? '₹${_calculateDiscount(selectedCoupon.value!).toStringAsFixed(2)}'
                          : '\$0.00',
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.bold,
                      )),
                    ],
                  ),
                  CommonButton(
                    width: 160,
                    height: 50,
                    text: AppTexts.useVoucher,
                    fontSize: 13,
                    onPressed: () {
                      if (selectedCoupon.value != null) {
                        checkOutController.postCouponValidate(code: selectedCoupon.value!.code, orderAmount:widget.orderAmount);
                        ever(checkOutController.validatedCouponData, (data) {
                          if (data != null && data['success'] == true) {
                            Navigator.pop(context, data);
                          }
                        });
                      } else {
                        Get.snackbar(
                          'No Coupon Selected',
                          'Please select a coupon to continue',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.orange.withOpacity(0.9),
                          colorText: Colors.white,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  double _calculateDiscount(Coupon coupon) {
    if (coupon.discountType == 'percentage') {
      double discount = (widget.orderAmount * coupon.discountValue / 100);
      if (coupon.maxDiscountAmount > 0 && discount > coupon.maxDiscountAmount) {
        discount = coupon.maxDiscountAmount.toDouble();
      }
      return discount;
    } else {
      // Fixed amount discount
      return coupon.discountValue.toDouble();
    }
  }

  Widget _buildPromoCard({
    required int index,
    required String icon,
    // required IconData icon,
    required String title,
    required String discount,
    required String validity,
    required bool isSelected,
    required void Function()? onTap
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          checkOutController.selectedPromoIndex = index;
        });
        onTap!();
      },
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          // color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.darkOrange : AppColors.lightGray,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 50.w,
              height: 50.h,
              decoration:  BoxDecoration(
                color: AppColors.darkGreen,
                shape: BoxShape.circle,
              ),
              child:Padding(
                padding: EdgeInsets.all(12.0.r),
                child: getSvgImage(icon),
              )
              // Icon(
              //   icon,
              //   color:AppColors.backGroundColor,
              //   size: 24.sp,
              // ),
            ),
            Spacing.width(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: title,
                    fontSize: 10,
                    fontWeight: AppFontWeights.bold,
                  ),
                  Spacing.height(4),
                  CommonText(
                    text: discount,
                    fontSize: AppDimensions.fontXMedium,
                    fontWeight: AppFontWeights.bold,
                  ),
                  Spacing.height(2),
                  Row(
                    children: [
                      CommonText(
                        text: validity,
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.blueLightGray,
                      ),
                      Spacer(),
                      CommonText(
                        text:AppTexts.details,
                        fontSize: AppDimensions.fontSmall,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.darkOrange,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

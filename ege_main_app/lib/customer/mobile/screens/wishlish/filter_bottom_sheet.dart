import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  final List<Map<String, dynamic>> _filterOptions = [
    {
      'icon': Icons.account_balance_wallet_outlined,
      'title': 'Cashback',
      'subtitle': 'Get change to pay for shopping.',
      'isSelected': true,
      'key': 'cashback',
      "image": "receipt_tax.svg",
    },
    {
      'icon': Icons.local_shipping_outlined,
      'title': 'Free Shipping',
      'subtitle': 'Enjoy special marked shop shipping discounts.',
      'isSelected': true,
      'key': 'freeShipping',
      "image": "delivered.svg",

    },
    {
      'icon': Icons.discount_outlined,
      'title': 'Discounts',
      'subtitle': 'Anything can be cheaper with a discount.',
      'isSelected': true,
      'key': 'discounts',
      "image": "ticket-discount.svg",

    },
    {
      'icon': Icons.price_change_outlined,
      'title': 'Wholesale Price',
      'subtitle': 'Buy a lot cheaper, various shipping available.',
      'isSelected': false,
      "image": "promotion.svg",
    },
    // {
    //   'icon': Icons.flash_on_outlined,
    //   'title': 'Flash Sale',
    //   'subtitle': 'Limited time offers with great deals.',
    //   'isSelected': false,
    //   'key': 'flashSale',
    // },
    // {
    //   'icon': Icons.star_outline,
    //   'title': 'Top Rated',
    //   'subtitle': 'Highly rated products by customers.',
    //   'isSelected': false,
    //   'key': 'topRated',
    // },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.backGroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(
                    Icons.close,
                    color: Colors.grey,
                    size: 24,
                  ),
                ),
                CommonText(
                  text: 'Best Offer',
                  fontSize: AppDimensions.fontMedium,
                  fontWeight: AppFontWeights.bold,
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      for (var option in _filterOptions) {
                        option['isSelected'] = false;
                      }
                    });
                  },
                  child: CommonText(
                    text: 'Reset',
                    fontSize: AppDimensions.fontSmall,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.darkOrange,
                  ),
                ),
              ],
            ),
          ),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              itemCount: _filterOptions.length,
              separatorBuilder: (context, index) => const SizedBox(height: 20),
              itemBuilder: (context, index) {
                final option = _filterOptions[index];
                return _buildFilterOption(
                  icon: option['image'],
                  title: option['title'],
                  subtitle: option['subtitle'],
                  isSelected: option['isSelected'],
                  onChanged: (value) {
                    setState(() {
                      option['isSelected'] = value!;
                    });
                  },
                );
              },
            ),
          ),
          Padding(padding:  EdgeInsets.all(20.r),
            child: SizedBox(
              width: double.infinity,
              height: 56.h,
              child: ElevatedButton(
                onPressed: () {
                  Map<String, bool> result = {};
                  for (var option in _filterOptions) {
                    result[option['key']] = option['isSelected'];
                  }
                  Get.back();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.pinkMagenta,
                  foregroundColor:AppColors.backGroundColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28.r),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Save',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
    );
  }

  Widget _buildFilterOption({
    // required IconData icon,
    required String icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required ValueChanged<bool?> onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r), border: Border.all(color: AppColors.borderColor)),
      padding: EdgeInsets.all(17.r),
      child: InkWell(
        onTap: () {
          setState(() {
            onChanged(isSelected = !isSelected);
          });
        },
        child: Row(
          children: [
            Container(
              // width: 48,
              // height: 48,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child:  Padding(
                padding:EdgeInsets.all(10.0.r),
                child: getSvgImage(icon,color: AppColors.buttonColor),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: title,
                    fontSize: AppDimensions.fontMedium,
                    fontWeight: AppFontWeights.semiBold,
                  ),
                   SizedBox(height: 4),
                  CommonText(
                    text: subtitle,
                    fontSize: 10,
                    fontWeight: AppFontWeights.medium,
                    color: AppColors.blueLightGray,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.pinkMagenta : Colors.grey[300]!,
                  width: 2,
                ),
                color: isSelected ? AppColors.pinkMagenta : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      color:AppColors.backGroundColor,
                      size: 16,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

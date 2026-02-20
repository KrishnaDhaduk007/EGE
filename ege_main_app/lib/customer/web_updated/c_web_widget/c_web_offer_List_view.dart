import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';

class OfferCardsListView extends StatelessWidget {
  const OfferCardsListView({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    final isMobile = w < 600;
    final isTablet = w >= 600 && w < 1024;

    final List<Map<String, dynamic>> offerData = [
      {
        'color': const Color(0xFFD9E9CB),
        'title': 'UPTO 25% OFF',
        'subtitle': 'Fresh Vegetables &\nOrganic Fruits',
        'price': null,
      },
      {
        'color': const Color(0xFFC9F2FF),
        'title': 'UPTO 30% OFF',
        'subtitle': 'Dairy Products &\nFresh Milk',
        'price': null,
      },
      {
        'color': const Color(0xFFDBC6AF),
        'title': 'SPECIAL DEAL',
        'subtitle': 'Premium Quality\nMeat & Seafood',
        'price': '9.99',
      },
    ];

    if (isMobile) {
      // Stack cards vertically on mobile
      return Column(
        children: offerData.map((offer) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _OfferCard(
              offer: offer,
              w: w,
              h: h,
              isMobile: true,
              isTablet: false,
            ),
          );
        }).toList(),
      );
    }

    // Side by side for tablet & desktop
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: offerData.map((offer) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: w * 0.005),
            child: _OfferCard(
              offer: offer,
              w: w,
              h: h,
              isMobile: false,
              isTablet: isTablet,
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _OfferCard extends StatelessWidget {
  final Map<String, dynamic> offer;
  final double w;
  final double h;
  final bool isMobile;
  final bool isTablet;

  const _OfferCard({
    required this.offer,
    required this.w,
    required this.h,
    required this.isMobile,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    final cardHeight = isMobile ? h * 0.22 : isTablet ? h * 0.30 : h * 0.35;

    return Container(
      height: cardHeight,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : isTablet ? w * 0.02 : w * 0.025,
        vertical: isMobile ? 16 : isTablet ? h * 0.03 : h * 0.045,
      ),
      decoration: BoxDecoration(
        color: offer['color'],
        borderRadius: BorderRadius.circular(isMobile ? 16 : w * 0.011),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: offer['title'],
                  color: AppColors.buttonColor,
                  fontSize: isMobile ? 12 : isTablet ? 13 : AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.semiBold,
                  letterSpacing: 2,
                ),
                SizedBox(height: isMobile ? 8 : h * 0.015),
                CommonText(
                  text: offer['subtitle'] ?? "The bounty of nature to\nyour doorstep",
                  color: AppColors.buttonColor,
                  fontSize: isMobile ? 16 : isTablet ? 18 : AppDimensions.fontLarge,
                  fontWeight: AppFontWeights.extraBold,
                ),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffFED700),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 12 : w * 0.01,
                      vertical: isMobile ? 10 : h * 0.012,
                    ),
                  ),
                  label: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CommonText(
                        text: "Shop Now",
                        fontSize: isMobile ? 11 : isTablet ? 11 : w * 0.010,
                        color: AppColors.buttonColor,
                        fontWeight: AppFontWeights.semiBold,
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward,
                        color: AppColors.buttonColor,
                        size: isMobile ? 14 : w * 0.012,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (offer['price'] != null) ...[
            const SizedBox(width: 8),
            Container(
              width: isMobile ? w * 0.18 : isTablet ? w * 0.1 : w * 0.06,
              height: isMobile ? w * 0.18 : isTablet ? w * 0.1 : w * 0.06,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage("assets/images/offer_box.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CommonText(
                    text: "Special offer",
                    fontSize: isMobile ? 8 : w * 0.007,
                    color: AppColors.backGroundColor,
                    fontWeight: AppFontWeights.medium,
                    textAlign: TextAlign.center,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CommonText(
                        text: "₹",
                        fontSize: isMobile ? 10 : w * 0.012,
                        color: AppColors.backGroundColor,
                        fontWeight: AppFontWeights.medium,
                      ),
                      CommonText(
                        text: offer['price'],
                        fontSize: isMobile ? 12 : w * 0.014,
                        color: AppColors.backGroundColor,
                        fontWeight: AppFontWeights.extraBold,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
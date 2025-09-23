import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';

class OfferCardsListView extends StatelessWidget {
  const OfferCardsListView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    final List<Map<String, dynamic>> offerData = [
      {
        'color': Color(0xFFD9E9CB),
        'title': 'UPTO 25% OFF',
        'subtitle': 'Fresh Vegetables &\nOrganic Fruits',
        'price': null,
      },
      {
        'color': Color(0xFFC9F2FF),
        'title': 'UPTO 30% OFF',
        'subtitle': 'Dairy Products &\nFresh Milk',
        'price': null,
      },
      {
        'color': Color(0xFFDBC6AF),
        'title': 'SPECIAL DEAL',
        'subtitle': 'Premium Quality\nMeat & Seafood',
        'price': '9.99',
      },
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: offerData
          .map((offer) => customOfferCard(
        context,
        offer['color'],
        offer['title'],
        subtitle: offer['subtitle'],
        price: offer['price'],
        screenHeight: screenHeight,
        screenWidth: screenWidth,
      ))
          .toList(),
    );
  }
}

Widget customOfferCard(BuildContext context, Color color, String title,
    {String? subtitle,
      String? price,
      required double screenHeight,
      required double screenWidth}) {
  return Expanded(
    child: Container(
      height: screenHeight * 0.35,
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.025,
        vertical: screenHeight * 0.045,
      ),
      margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.005),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(screenWidth * 0.011),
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
                  text: title,
                  color: AppColors.buttonColor,
                  fontSize: AppDimensions.fontXMedium,
                  fontWeight: AppFontWeights.semiBold,
                  letterSpacing: 2,
                ),
                SizedBox(height: screenHeight * 0.015),
                CommonText(
                  text: subtitle ?? "The bounty of nature to\nyour doorstep",
                  color: AppColors.buttonColor,
                  fontSize: AppDimensions.fontLarge,
                  fontWeight: AppFontWeights.extraBold,
                ),
                SizedBox(height: screenHeight * 0.047),
                Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xffFED700),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.01,
                          vertical: screenHeight * 0.015,
                        ),
                      ),
                      label: Row(
                        children: [
                          CommonText(
                            text: "Shop Now",
                            fontSize: screenWidth * 0.010,
                            color: AppColors.buttonColor,
                            fontWeight: AppFontWeights.semiBold,
                          ),
                          SizedBox(width: screenHeight * 0.003),
                          Icon(
                            Icons.arrow_forward,
                            color: AppColors.buttonColor,
                            size: screenWidth * 0.012,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (price != null) ...[
            Container(
              width: screenWidth * 0.06,
              height: screenWidth * 0.06,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage("assets/images/offer_box.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CommonText(
                    text: "Special offer",
                    fontSize: screenWidth * 0.007,
                    color: AppColors.backGroundColor,
                    fontWeight: AppFontWeights.medium,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CommonText(
                        text: "\$",
                        fontSize: screenWidth * 0.012,
                        color: AppColors.backGroundColor,
                        fontWeight: AppFontWeights.medium,
                      ),
                      CommonText(
                        text: price,
                        fontSize: screenWidth * 0.014,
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
    ),
  );
}

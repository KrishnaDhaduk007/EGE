import 'package:ege_main_app/customer/web_updated/controller/home/c_web_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';

class TrendingNowSection extends StatelessWidget {
  TrendingNowSection({super.key});

  final CWebHomeController cWebHomeController = Get.put(CWebHomeController());

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Padding(
          padding: EdgeInsets.symmetric(
            vertical: _getResponsivePadding(constraints.maxWidth),
            horizontal: _getHorizontalPadding(constraints.maxWidth),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(constraints.maxWidth),
              SizedBox(height: _getHeaderSpacing(constraints.maxWidth)),
              _buildProductGrid(constraints.maxWidth),
            ],
          ),
        );
      },
    );
  }

  double _getResponsivePadding(double screenWidth) {
    if (screenWidth > 1200) return 24.0; // Desktop
    if (screenWidth > 768) return 20.0;  // Tablet
    return 16.0; // Mobile
  }

  double _getHorizontalPadding(double screenWidth) {
    if (screenWidth > 1200) return 32.0; // Desktop
    if (screenWidth > 768) return 24.0;  // Tablet
    return 16.0; // Mobile
  }

  double _getHeaderSpacing(double screenWidth) {
    if (screenWidth > 1200) return 32.0; // Desktop
    if (screenWidth > 768) return 24.0;  // Tablet
    return 16.0; // Mobile
  }

  int _getCrossAxisCount(double screenWidth) {
    if (screenWidth > 1400) return 7; // Large Desktop
    if (screenWidth > 1200) return 6; // Desktop
    if (screenWidth > 900) return 5;  // Large Tablet
    if (screenWidth > 768) return 4;  // Tablet
    if (screenWidth > 600) return 3;  // Large Mobile
    return 2; // Mobile
  }

  double _getChildAspectRatio(double screenWidth) {
    if (screenWidth > 1200) return 0.71; // Desktop
    if (screenWidth > 768) return 0.75;  // Tablet
    return 0.8; // Mobile
  }

  Widget _buildHeader(double screenWidth) {
    bool isMobile = screenWidth <= 768;
    
    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(
            text: "Trending Right Now",
            fontSize: _getHeaderFontSize(screenWidth),
            fontWeight: AppFontWeights.semiBold,
            color: AppColors.buttonColor,
          ),
          SizedBox(height: 12.0),
          Row(
            children: [
              Expanded(
                child: Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
              ),
              SizedBox(width: 16.0),
              ArrowButton(
                icon: Icons.arrow_back_ios_new, 
                color: AppColors.darkGray,
                size: _getArrowSize(screenWidth),
              ),
              SizedBox(width: 8.0),
              ArrowButton(
                icon: Icons.arrow_forward_ios, 
                color: AppColors.buttonColor,
                size: _getArrowSize(screenWidth),
              ),
            ],
          ),
        ],
      );
    }

    return Row(
      children: [
        CommonText(
          text: "Trending Right Now",
          fontSize: _getHeaderFontSize(screenWidth),
          fontWeight: AppFontWeights.semiBold,
          color: AppColors.buttonColor,
        ),
        SizedBox(width: screenWidth * 0.05),
        Expanded(
          child: Divider(color: AppColors.blueLightGray.withOpacity(0.5)),
        ),
        SizedBox(width: 20.0),
        ArrowButton(
          icon: Icons.arrow_back_ios_new, 
          color: AppColors.darkGray,
          size: _getArrowSize(screenWidth),
        ),
        SizedBox(width: 10.0),
        ArrowButton(
          icon: Icons.arrow_forward_ios, 
          color: AppColors.buttonColor,
          size: _getArrowSize(screenWidth),
        ),
      ],
    );
  }

  double _getHeaderFontSize(double screenWidth) {
    if (screenWidth > 1200) return AppDimensions.fontXLarge;
    if (screenWidth > 768) return AppDimensions.fontLarge;
    return AppDimensions.fontMedium + 2;
  }

  double _getArrowSize(double screenWidth) {
    if (screenWidth > 1200) return 24.0;
    if (screenWidth > 768) return 22.0;
    return 20.0;
  }

  Widget _buildProductGrid(double screenWidth) {
    return Obx(() {
      final products = cWebHomeController.products;
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: products.length + 1,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: _getCrossAxisCount(screenWidth),
          mainAxisSpacing: _getGridSpacing(screenWidth),
          crossAxisSpacing: _getGridSpacing(screenWidth),
          childAspectRatio: _getChildAspectRatio(screenWidth),
        ),
        itemBuilder: (context, index) {
          if (index == products.length) {
            return ShopNowCard(screenWidth: screenWidth);
          }
          return ProductCard(
            product: products[index], 
            screenWidth: screenWidth,
          );
        },
      );
    });
  }

  double _getGridSpacing(double screenWidth) {
    if (screenWidth > 1200) return 16.0;
    if (screenWidth > 768) return 12.0;
    return 8.0;
  }
}

class ArrowButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  
  const ArrowButton({
    super.key, 
    required this.icon, 
    required this.color,
    this.size = 22.0,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          border: Border.all(color: color),
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Icon(icon, size: size, color: color),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Map<String, String> product;
  final double screenWidth;
  
  const ProductCard({
    super.key, 
    required this.product,
    required this.screenWidth,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CWebHomeController>();

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_getBorderRadius()),
        color: AppColors.backGroundColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 7,
            child: _buildImageSection(controller),
          ),
          Expanded(
            flex: 3,
            child: _buildProductInfo(),
          ),
        ],
      ),
    );
  }

  double _getBorderRadius() {
    if (screenWidth > 1200) return 12.0;
    if (screenWidth > 768) return 10.0;
    return 8.0;
  }

  Widget _buildImageSection(CWebHomeController controller) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(_getBorderRadius()),
          child: Image.network(
            product['image'] ?? "",
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          child: _offerTag(),
        ),
        Positioned(
          top: _getIconPadding(),
          right: _getIconPadding(),
          child: Obx(() {
            final isFav = controller.isFavorite(product['name'] ?? "");
            return InkWell(
              onTap: () => controller.toggleFavorite(product['name'] ?? ""),
              child: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? AppColors.pinkMagenta : AppColors.darkGray,
                size: _getIconSize(),
              ),
            );
          }),
        ),
        Positioned(
          bottom: _getBottomBadgePosition(),
          left: _getHorizontalPadding(),
          right: _getHorizontalPadding(),
          child: _lowCarbonBadge(),
        ),
        Positioned(
          bottom: _getBottomButtonPosition(),
          left: _getHorizontalPadding(),
          right: _getHorizontalPadding(),
          child: _addToBagButton(),
        ),
      ],
    );
  }

  double _getIconPadding() {
    if (screenWidth > 1200) return 8.0;
    if (screenWidth > 768) return 6.0;
    return 4.0;
  }

  double _getIconSize() {
    if (screenWidth > 1200) return 20.0;
    if (screenWidth > 768) return 18.0;
    return 16.0;
  }

  double _getHorizontalPadding() {
    if (screenWidth > 1200) return 12.0;
    if (screenWidth > 768) return 10.0;
    return 8.0;
  }

  double _getBottomBadgePosition() {
    if (screenWidth > 1200) return 40.0;
    if (screenWidth > 768) return 35.0;
    return 30.0;
  }

  double _getBottomButtonPosition() {
    if (screenWidth > 1200) return 8.0;
    if (screenWidth > 768) return 6.0;
    return 4.0;
  }

  Widget _buildProductInfo() {
    return Padding(
      padding: EdgeInsets.all(_getContentPadding()),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Expanded(
                child: CommonText(
                  text: product['name'] ?? "",
                  fontSize: _getProductNameFontSize(),
                  fontWeight: AppFontWeights.extraBold,
                  color: AppColors.buttonColor,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: 4.0),
              getSvgImage("carbon.svg", 
                color: AppColors.darkGreen,
                height: _getIconSize() - 2,
                width: _getIconSize() - 2,
              ),
              Spacer(),
              CommonText(
                text: product['weight'] ?? "",
                fontSize: _getProductDetailFontSize(),
                fontWeight: AppFontWeights.extraBold,
                color: AppColors.buttonColor,
              ),
            ],
          ),
          SizedBox(height: 4.0),
          Row(
            children: [
              CommonText(
                text: product['price'] ?? "",
                fontSize: _getProductDetailFontSize(),
                fontWeight: AppFontWeights.bold,
                color: AppColors.buttonColor,
              ),
              SizedBox(width: 4.0),
              Expanded(
                child: CommonText(
                  text: "MRP ${product['mrp'] ?? ""}",
                  fontSize: _getProductDetailFontSize() - 1,
                  fontWeight: AppFontWeights.medium,
                  color: AppColors.buttonColor,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: _getDiscountPadding(),
                  vertical: _getDiscountPadding() / 2,
                ),
                decoration: BoxDecoration(
                  color: AppColors.blue,
                  borderRadius: BorderRadius.circular(4.0),
                ),
                child: CommonText(
                  text: product['discount'] ?? "",
                  fontSize: _getDiscountFontSize(),
                  fontWeight: AppFontWeights.extraBold,
                  color: AppColors.backGroundColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  double _getContentPadding() {
    if (screenWidth > 1200) return 8.0;
    if (screenWidth > 768) return 6.0;
    return 4.0;
  }

  double _getProductNameFontSize() {
    if (screenWidth > 1200) return AppDimensions.fontMedium;
    if (screenWidth > 768) return AppDimensions.fontSmall + 1;
    return AppDimensions.fontSmall;
  }

  double _getProductDetailFontSize() {
    if (screenWidth > 1200) return AppDimensions.fontSmall;
    if (screenWidth > 768) return AppDimensions.fontSmall - 1;
    return AppDimensions.fontSmall - 2;
  }

  double _getDiscountFontSize() {
    if (screenWidth > 1200) return AppDimensions.fontSmall - 2;
    if (screenWidth > 768) return AppDimensions.fontSmall - 3;
    return AppDimensions.fontSmall - 4;
  }

  double _getDiscountPadding() {
    if (screenWidth > 1200) return 6.0;
    if (screenWidth > 768) return 5.0;
    return 4.0;
  }

  Widget _addToBagButton() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: _getButtonPadding()),
      decoration: BoxDecoration(
        color: AppColors.blue,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Center(
        child: CommonText(
          text: "Add to Bag",
          fontSize: _getButtonFontSize(),
          fontWeight: AppFontWeights.bold,
          color: AppColors.backGroundColor,
        ),
      ),
    );
  }

  double _getButtonPadding() {
    if (screenWidth > 1200) return 6.0;
    if (screenWidth > 768) return 5.0;
    return 4.0;
  }

  double _getButtonFontSize() {
    if (screenWidth > 1200) return AppDimensions.fontSmall;
    if (screenWidth > 768) return AppDimensions.fontSmall - 1;
    return AppDimensions.fontSmall - 2;
  }

  Widget _lowCarbonBadge() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: _getBadgePadding(),
        vertical: _getBadgePadding() / 2,
      ),
      decoration: BoxDecoration(
        color: AppColors.darkGreen,
        borderRadius: BorderRadius.circular(20.0),
        gradient: LinearGradient(colors: [Color(0xFF009F51), Color(0xFF006031)]),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          getSvgImage(
            "carbon.svg", 
            color: AppColors.backGroundColor, 
            height: _getBadgeIconSize(), 
            width: _getBadgeIconSize(),
          ),
          SizedBox(width: 2.0),
          CommonText(
            text: "Low Carbon Product",
            fontSize: _getBadgeFontSize(),
            fontWeight: AppFontWeights.semiBold,
            color: AppColors.backGroundColor,
          ),
        ],
      ),
    );
  }

  double _getBadgePadding() {
    if (screenWidth > 1200) return 8.0;
    if (screenWidth > 768) return 6.0;
    return 4.0;
  }

  double _getBadgeIconSize() {
    if (screenWidth > 1200) return 18.0;
    if (screenWidth > 768) return 16.0;
    return 14.0;
  }

  double _getBadgeFontSize() {
    if (screenWidth > 1200) return AppDimensions.fontSmall - 3;
    if (screenWidth > 768) return AppDimensions.fontSmall - 4;
    return AppDimensions.fontSmall - 5;
  }

  Widget _offerTag() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: _getOfferPadding(),
        vertical: _getOfferPadding() / 3,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(_getBorderRadius()),
          topLeft: Radius.circular(_getBorderRadius()),
        ),
        gradient: LinearGradient(colors: [Color(0xFF009F51), Color(0xFF006031)]),
      ),
      child: CommonText(
        text: product['offer'] ?? "",
        fontSize: _getOfferFontSize(),
        fontWeight: AppFontWeights.extraBold,
        color: AppColors.backGroundColor,
      ),
    );
  }

  double _getOfferPadding() {
    if (screenWidth > 1200) return 6.0;
    if (screenWidth > 768) return 5.0;
    return 4.0;
  }

  double _getOfferFontSize() {
    if (screenWidth > 1200) return AppDimensions.fontSmall;
    if (screenWidth > 768) return AppDimensions.fontSmall - 1;
    return AppDimensions.fontSmall - 2;
  }
}

class ShopNowCard extends StatelessWidget {
  final double screenWidth;
  
  const ShopNowCard({super.key, required this.screenWidth});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_getBorderRadius()),
        color: AppColors.backGroundColor,
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_bag_outlined, 
            size: _getIconSize(), 
            color: Colors.pinkAccent,
          ),
          SizedBox(height: _getSpacing()),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              "More than you expect…",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: _getDescriptionFontSize(), 
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(height: _getSpacing()),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: _getButtonPadding(),
              vertical: _getButtonPadding() / 2,
            ),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Text(
              "Shop Now →", 
              style: TextStyle(
                color: AppColors.backGroundColor, 
                fontSize: _getButtonFontSize(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  double _getBorderRadius() {
    if (screenWidth > 1200) return 12.0;
    if (screenWidth > 768) return 10.0;
    return 8.0;
  }

  double _getIconSize() {
    if (screenWidth > 1200) return screenWidth * 0.04;
    if (screenWidth > 768) return screenWidth * 0.05;
    return screenWidth * 0.08;
  }

  double _getSpacing() {
    if (screenWidth > 1200) return 12.0;
    if (screenWidth > 768) return 10.0;
    return 8.0;
  }

  double _getDescriptionFontSize() {
    if (screenWidth > 1200) return 14.0;
    if (screenWidth > 768) return 13.0;
    return 12.0;
  }

  double _getButtonFontSize() {
    if (screenWidth > 1200) return 14.0;
    if (screenWidth > 768) return 13.0;
    return 12.0;
  }

  double _getButtonPadding() {
    if (screenWidth > 1200) return 20.0;
    if (screenWidth > 768) return 16.0;
    return 12.0;
  }
}

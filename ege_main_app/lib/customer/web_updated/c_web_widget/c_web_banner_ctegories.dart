import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/spacing_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class BannerWithCategoriesSection1 extends StatelessWidget {
  BannerWithCategoriesSection1({super.key});

  final List<Category> categories = [
    Category(title: 'Fresh Vegetables', images: [
      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',
      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',
      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',
      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',
    ]),
    Category(title: 'Mangoes & Melons', images: [
      'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg',
      'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg',
      'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg',
      'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg',
    ]),
    Category(title: 'Fresh Fruits', images: [
      'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=',
      'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=',
      'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=',
      'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=',
    ]),
    Category(title: 'Exotics & Premium', images: [
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120',
    ]),
    Category(title: 'Leafy, Herbs & Seasonings', images: [
      'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528',
      'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528',
      'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528',
      'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528',
    ]),
    Category(title: 'Organics & Hydroponics', images: [
      'https://media.istockphoto.com/id/1340230644/photo/closeup-of-garlic-bulbs-on-wooden-table-with-garlics-blur-background-a-set-of-fresh-garlic-on.jpg?s=612x612&w=0&k=20&c=ViGupj8zL6dDwWKe79V5R2J_NyUqIMLpHduY1e58LGM=',
      'https://media.istockphoto.com/id/1340230644/photo/closeup-of-garlic-bulbs-on-wooden-table-with-garlics-blur-background-a-set-of-fresh-garlic-on.jpg?s=612x612&w=0&k=20&c=ViGupj8zL6dDwWKe79V5R2J_NyUqIMLpHduY1e58LGM=',
      'https://media.istockphoto.com/id/1340230644/photo/closeup-of-garlic-bulbs-on-wooden-table-with-garlics-blur-background-a-set-of-fresh-garlic-on.jpg?s=612x612&w=0&k=20&c=ViGupj8zL6dDwWKe79V5R2J_NyUqIMLpHduY1e58LGM=',
      'https://media.istockphoto.com/id/1340230644/photo/closeup-of-garlic-bulbs-on-wooden-table-with-garlics-blur-background-a-set-of-fresh-garlic-on.jpg?s=612x612&w=0&k=20&c=ViGupj8zL6dDwWKe79V5R2J_NyUqIMLpHduY1e58LGM=',
    ]),
    Category(title: 'Cuts & Sprouts', images: [
      'https://media.istockphoto.com/id/1413857266/photo/pile-of-sliced-and-whole-brussels-sprouts-with-chefs-knife-halved-and-thinly-sliced-brussels.jpg?s=612x612&w=0&k=20&c=M7SqpCJ8K3E-jX0Ut1ggSIZEGbfZ1sgMUfh1j3WsLFY=',
      'https://media.istockphoto.com/id/1413857266/photo/pile-of-sliced-and-whole-brussels-sprouts-with-chefs-knife-halved-and-thinly-sliced-brussels.jpg?s=612x612&w=0&k=20&c=M7SqpCJ8K3E-jX0Ut1ggSIZEGbfZ1sgMUfh1j3WsLFY=',
      'https://media.istockphoto.com/id/1413857266/photo/pile-of-sliced-and-whole-brussels-sprouts-with-chefs-knife-halved-and-thinly-sliced-brussels.jpg?s=612x612&w=0&k=20&c=M7SqpCJ8K3E-jX0Ut1ggSIZEGbfZ1sgMUfh1j3WsLFY=',
      'https://media.istockphoto.com/id/1413857266/photo/pile-of-sliced-and-whole-brussels-sprouts-with-chefs-knife-halved-and-thinly-sliced-brussels.jpg?s=612x612&w=0&k=20&c=M7SqpCJ8K3E-jX0Ut1ggSIZEGbfZ1sgMUfh1j3WsLFY=',
    ]),
  ];

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26.r),
              color: AppColors.darkGreen,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Spacing.height(42),
                      CommonText(
                        text: "Best sales of the week",
                        fontSize: AppDimensions.fontXLarge36 + 6.sp,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.backGroundColor,
                        textAlign: TextAlign.center,
                        textHeight: 1,
                      ),
                      Spacing.height(18),
                      CommonText(
                        text: "Fresh vegetables are an essential component of a healthy and wholesome diet.",
                        fontSize: AppDimensions.fontMedium,
                        fontWeight: AppFontWeights.semiBold,
                        color: AppColors.backGroundColor,
                        textAlign: TextAlign.center,
                      ),
                      // ... rest of your first column content
                    ],
                  ),
                ],
              ),
            ),
          ),
          Spacing.width(24),
          Expanded(
            flex: 2,
            child: Column(
              children: [
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: categories.length > 8 ? 8 : categories.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.78,
                  ),
                  itemBuilder: (context, index) {
                    return Container(
                      // your grid item code
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );

  }
}

class BannerWithCategoriesSection extends StatelessWidget {
  final bool isShowLeftBanner;
  final void Function()? onTap;
  final List<Category> categories;

  BannerWithCategoriesSection({
    super.key,
    this.isShowLeftBanner = false,
    this.onTap,
    List<Category>? categories,
  }) : categories = categories ?? _defaultCategories;

  static final List<Category> _defaultCategories = [
    Category(title: 'Fresh Vegetables', images: [
      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',
      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',
      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',
      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',
    ]),
    Category(title: 'Mangoes & Melons', images: [
      'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg',
      'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg',
      'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg',
      'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg',
    ]),
    Category(title: 'Fresh Fruits', images: [
      'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=',
      'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=',
      'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=',
      'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=',
    ]),
    Category(title: 'Exotics & Premium', images: [
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120',
    ]),
    Category(title: 'Leafy, Herbs & Seasonings', images: [
      'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528',
      'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528',
      'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528',
      'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528',
    ]),
    Category(title: 'Fresh Vegetables', images: [
      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',
      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',
      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',
      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',
    ]),
    Category(title: 'Mangoes & Melons', images: [
      'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg',
      'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg',
      'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg',
      'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg',
    ]),
    Category(title: 'Fresh Fruits', images: [
      'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=',
      'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=',
      'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=',
      'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=',
    ]),
    Category(title: 'Exotics & Premium', images: [
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120',
    ]),
    Category(title: 'Leafy, Herbs & Seasonings', images: [
      'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528',
      'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528',
      'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528',
      'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528',
    ]),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        final isMobile = constraints.maxWidth <= 600;
        final isTablet = constraints.maxWidth > 600 && constraints.maxWidth <= 1024;
        final isDesktop = constraints.maxWidth > 1024;
       double width= MediaQuery.of(context).size.width;
        double height = MediaQuery.of(context).size.height;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isShowLeftBanner && !isMobile)
              Expanded(
                flex: isDesktop ? 1 : 2,
                child: Container(
                  height:MediaQuery.of(context).size.height/2,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26.r),
                    color: AppColors.darkGreen,
                  ),
                  padding: EdgeInsets.all(isMobile ? 12.w : 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Spacing.height(isMobile ? 12 : 20),
                      CommonText(
                        text: "Best sales of the\n week",
                        fontSize: isDesktop
                            ? 32.sp : isTablet ? 24.sp : 18.sp,
                        fontWeight: AppFontWeights.medium,
                        color: AppColors.backGroundColor,
                        textAlign: TextAlign.center,
                      ),
                      Spacing.height(8),
                      CommonText(
                        text:
                        "Fresh vegetables are an essential component of a healthy and\n wholesome diet.",
                        fontSize: isMobile ? 10.sp : 14.sp,
                        fontWeight: AppFontWeights.semiBold,
                        color: AppColors.backGroundColor,
                        textAlign: TextAlign.center,
                      ),
                      Spacing.height(isMobile ? 10 : 16),
                      Row(mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xffFED700),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30.r),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: isMobile ? 12.w : 16.w,
                                vertical: isMobile ? 12.h : 15.h,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CommonText(
                                  text: "Shop Now",
                                  fontSize: isMobile ? 10.sp : 16.sp,
                                  color: AppColors.buttonColor,
                                  fontWeight: AppFontWeights.semiBold,
                                ),
                                SizedBox(width: 4.w),
                                Icon(
                                  Icons.arrow_forward,
                                  size: isMobile ? 12.sp : 16.sp,
                                  color: AppColors.buttonColor,
                                ),
                              ],
                            ),
                          ),
                          Spacing.width(40),
                          Padding(
                            padding: const EdgeInsets.only(top: 30),
                            child: Container(
                              width: width /12,
                              height:  height /12,
                              decoration: BoxDecoration(
                                color:  AppColors.red,
                                shape: BoxShape.circle,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CommonText(text:"Save Upto",
                                      fontSize: width /250,
                                      color: AppColors.backGroundColor,
                                      fontWeight: AppFontWeights.medium),
                                  CommonText(text:"50%\nOFF",
                                      fontSize:  width /220,
                                      color: AppColors.backGroundColor,
                                      fontWeight: AppFontWeights.bold),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            if (!isMobile) Spacing.width(16),
            Expanded(
              flex: isDesktop ? 2 : 3,
              child: Column(
                children: [
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: categories.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isDesktop
                          ? 5 : isTablet
                          ? 4 : 3,
                      crossAxisSpacing: isMobile ? 8.w : 12.w,
                      mainAxisSpacing: isMobile ? 8.h : 12.h,
                      childAspectRatio: isDesktop ? 0.8 : isTablet ? 0.9 : 0.85,
                    ),
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      return GestureDetector(
                        onTap: onTap,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(color: AppColors.lightGray),
                            color:AppColors.blueGrey.withOpacity(0.3),
                          ),
                          padding: EdgeInsets.all(isMobile ? 6.w : 8.w),
                          child: Column(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Row(
                                  children: [
                                    Expanded(child: _imageBox(category.images.length > 0 ? category.images[0] : '')),
                                    SizedBox(width: 4.w),
                                    Expanded(child: _imageBox(category.images.length > 1 ? category.images[1] : '')),
                                  ],
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Expanded(
                                flex: 2,
                                child: Row(
                                  children: [
                                    Expanded(child: _imageBox(category.images.length > 2 ? category.images[2] : '')),
                                    SizedBox(width: 4.w),
                                    Expanded(child: _imageBox(category.images.length > 3 ? category.images[3] : '')),
                                  ],
                                ),
                              ),
                              SizedBox(height: 6.h),
                              CommonText(
                                text: category.title,
                                fontSize: isMobile ? 10.sp : 12.sp,
                                fontWeight: AppFontWeights.extraBold,
                                color: AppColors.buttonColor,
                                textAlign: TextAlign.center,
                                overflow: isMobile ? TextOverflow.visible : TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 4.h),
                              if(!isMobile)
                              ElevatedButton.icon(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.blue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30.r),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isMobile ? 8.w : 12.w,
                                    vertical: isMobile ? 4.h : 6.h,
                                  ),
                                ),
                                label: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CommonText(
                                      text: "Check Now",
                                      fontSize: isMobile ? 9.sp : 11.sp,
                                      color: AppColors.backGroundColor,
                                      fontWeight: AppFontWeights.medium,
                                    ),
                                    SizedBox(width: 4.w),
                                    Icon(Icons.arrow_forward,
                                        size: isMobile ? 12.sp : 14.sp,
                                        color: AppColors.backGroundColor),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  // if (!isMobile && categories.length > 8)
                  //   Padding(
                  //     padding: EdgeInsets.only(top: 12.h),
                  //     child: ElevatedButton(
                  //       onPressed: () {},
                  //       style: ElevatedButton.styleFrom(
                  //         backgroundColor: AppColors.buttonColor,
                  //         shape: RoundedRectangleBorder(
                  //           borderRadius: BorderRadius.circular(20.r),
                  //         ),
                  //         padding: EdgeInsets.symmetric(
                  //           horizontal: isMobile ? 12.w : 20.w,
                  //           vertical: isMobile ? 6.h : 10.h,
                  //         ),
                  //       ),
                  //       child: Text(
                  //         "View All",
                  //         style: TextStyle(
                  //           fontSize: isMobile ? 12.sp : 14.sp,
                  //           color: AppColors.backGroundColor,
                  //           fontWeight: FontWeight.bold,
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _imageBox(String url) {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          color: AppColors.blueGrey,
        ),
        child: url.isNotEmpty
            ? ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Image.network(
                  url,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[200],
                      child: Icon(Icons.image, color: AppColors.blueGrey),
                    );
                  },
                ),
              )
            : Container(
                color: Colors.grey[200],
                child: Icon(Icons.image, color:AppColors.blueGrey)
              ),
      ),
    );
  }
}

class Category {
  final String title;
  final List<String> images;
  final List<Map<String, dynamic>> items;
  final List<Map<String, String>>? products;

  Category({required this.title, required this.images, this.items = const [],this.products,
  });
}


import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ExploreMoreCardView extends StatefulWidget {
  const ExploreMoreCardView({super.key, this.title, this.buttonName, this.lastRow, this.twoLineOnly, this.buttonPadding, required this.productsList});
  final String?  title;
  final String?  buttonName;
  final bool?  lastRow;
  final bool?  twoLineOnly;
  final double?  buttonPadding;
  final List<Map<String, String>> productsList;

  @override
  State<ExploreMoreCardView> createState() => _ExploreMoreCardViewState();
}

class _ExploreMoreCardViewState extends State<ExploreMoreCardView> {
  @override
  Widget build(BuildContext context) {
    final images = widget.productsList.skip(5).take(widget.productsList.length).toList();

    return Container(
      width: Get.width *0.09.w,
      height: double.infinity,
      padding: EdgeInsets.zero,
      decoration: BoxDecoration(
        color: Color(0xFFF1F2F2),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Column(
          children: [
            Column(
              children: List.generate(3, (row) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.r),
                  child: SizedBox(
                    height: 45.h,
                    child: Row(
                      children: List.generate(3, (col) {
                        int index = row * 3 + col;
                        if (index >= images.length) {
                          return const Expanded(child: SizedBox());
                        }
                        return Expanded(
                          child: _imageBox(images[index]['image'] ?? ''),
                        );
                      }),
                    ),
                  ),
                );
              }),
            ),
            SizedBox(height: 4.h),
            CommonText(
              text: widget.title ?? "More than you \nexpect...",
              fontSize:  10.sp,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
              textAlign: TextAlign.center,
              overflow:  TextOverflow.ellipsis,
            ),
            SizedBox(height: 3.h),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: widget.buttonPadding ??20.r),
              child: ElevatedButton.icon(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.greenColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal:  12.w,
                    vertical:  4.h,
                  ),
                ),
                label: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CommonText(
                      text: widget.buttonName ?? "Shop Now",
                      fontSize:  7.sp,
                      color: AppColors.backGroundColor,
                      fontWeight: AppFontWeights.medium,
                    ),
                    SizedBox(width: 4.w),
                    Icon(Icons.arrow_right_alt_outlined,
                        size:  10.sp,
                        color: AppColors.backGroundColor),
                  ],
                ),
              ),
            ),
          ],
        ),
      )
    );
  }

  Widget _imageBox(String url) {
    const defaultImage =
        "https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000";
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.r, horizontal: 4.r),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.r),
        child: Image.network(
          url.isEmpty ? defaultImage : url,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Image.network(
              defaultImage,
              fit: BoxFit.cover,
            );
          },
        ),
      ),
    );
  }
}

import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class ExploreMoreCardView extends StatefulWidget {
  const ExploreMoreCardView({super.key, this.title, this.buttonName, this.lastRow, this.twoLineOnly, this.buttonPadding, required this.productsList, this.onPressed});
  final String?  title;
  final String?  buttonName;
  final bool?  lastRow;
  final bool?  twoLineOnly;
  final double?  buttonPadding;
  final List<Map<String, String>> productsList;
  final void Function()? onPressed;

  @override
  State<ExploreMoreCardView> createState() => _ExploreMoreCardViewState();
}

class _ExploreMoreCardViewState extends State<ExploreMoreCardView> {
  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    final images = widget.productsList.length > 9
        ? widget.productsList.skip(9).take(9).toList()
        : widget.productsList.take(widget.productsList.length).toList();

    double getResponsiveFont(double width, double base) {
      if (width >= 1440) return base * 1.4;
      if (width >= 1024) return base * 1.2;
      if (width >= 768) return base * 1.1;
      return base;
    }

    double getResponsiveHeight(double width, double base) {
      if (width >= 1440) return base * 1.5;
      if (width >= 1024) return base * 1.3;
      return base;
    }

    final titleFont = getResponsiveFont(w, 6);
    final buttonHeight = getResponsiveHeight(w, 13);

    return Container(
        width: _cardWidth(w),
        padding: EdgeInsets.zero,
        decoration: BoxDecoration(
          color: Color(0xFFF1F2F2),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          children: [
            Column(
              children: List.generate(3, (row) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.r),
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
                );
              }),
            ),
            // const Spacer(),
            SizedBox(height: h/40),
            CommonText(
              text: widget.title ?? "More than you \nexpect...",
              fontSize:  titleFont,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
              textAlign: TextAlign.center,
              overflow:  TextOverflow.ellipsis,
            ),
            SizedBox(height: 3.h),
            SizedBox(
              height: buttonHeight,
              child: Padding(
                padding:  EdgeInsets.symmetric(horizontal: widget.buttonPadding ??20.r),
                child: ElevatedButton.icon(
                  onPressed: widget.onPressed,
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
            ),
            SizedBox(height: 3.h),

          ],
        )
    );
  }

  double _cardWidth(double w) {
    if (w >= 1440) return w * 0.11;
    if (w >= 1024) return w * 0.13;
    return w * 0.15;
  }


  Widget _imageBox(String url) {
    final w = MediaQuery.of(context).size.width;
    final imageHeight = (w >= 1024 ? 170.0 : 140.0);
    const defaultImage =
        "https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000";
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.r, horizontal: 4.r),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.r),
        child: Image.network(
          url.isEmpty ? defaultImage : url,
          fit: BoxFit.cover,height: imageHeight / 4,
          errorBuilder: (context, error, stackTrace) {
            return Image.network(
              defaultImage,
              fit: BoxFit.cover,height:  imageHeight / 4,
            );
          },
        ),
      ),
    );
  }
}

import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExploreMoreCardView extends StatefulWidget {
  const ExploreMoreCardView({super.key, this.title, this.buttonName, this.lastRow, this.twoLineOnly, this.buttonPadding});
  final String?  title;
  final String?  buttonName;
  final bool?  lastRow;
  final bool?  twoLineOnly;
  final double?  buttonPadding;

  @override
  State<ExploreMoreCardView> createState() => _ExploreMoreCardViewState();
}

class _ExploreMoreCardViewState extends State<ExploreMoreCardView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFF1F2F2),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 10),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 8.r),
              child: SizedBox(
                height: 50.h,
                child: Row(
                  children: [
                    Expanded(child: _imageBox(      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',)),
                    Expanded(child: _imageBox(      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',)),
                    Expanded(child: _imageBox(      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',)),
                  ],
                ),
              ),
            ),
            // SizedBox(height: 1.h),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 8.r),
              child: SizedBox(
                height: 50.h,
                child: Row(
                  children: [
                    Expanded(child: _imageBox('https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',)),
                    Expanded(child: _imageBox('https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',)),
                    Expanded(child: _imageBox('https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',)),
                  ],
                ),
              ),
            ),
            if(widget.lastRow??true)
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 8.r),
                child: SizedBox(
                  height: 50.h,
                  child: Row(
                    children: [
                      Expanded(child: _imageBox(      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',)),
                      Expanded(child: _imageBox(      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',)),
                      Expanded(child: _imageBox(      'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dG9tYXRvfGVufDB8fDB8fHww',)),
                    ],
                  ),
                ),
              ),
            SizedBox(height: 8.h),
            CommonText(
              text: widget.title ?? "More than you \nexpect...",
              fontSize:  12.sp,
              fontWeight: AppFontWeights.bold,
              color: AppColors.buttonColor,
              textAlign: TextAlign.center,
              overflow:  TextOverflow.ellipsis,
            ),
            SizedBox(height: 8.h),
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
                    vertical:  6.h,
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
      ),
    );
  }

  Widget _imageBox(String url) {
    return Padding(
      padding:  EdgeInsets.symmetric(vertical:4.r,horizontal: 4.r),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          image: DecorationImage(
            image: NetworkImage(url),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

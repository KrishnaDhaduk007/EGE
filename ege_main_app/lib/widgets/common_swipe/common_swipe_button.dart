import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/utils/app_texts.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:ege_main_app/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Added 01/09
class SwipeToStartButton extends StatefulWidget {
  final VoidCallback onSwipe;

  const SwipeToStartButton({super.key, required this.onSwipe});

  @override
  State<SwipeToStartButton> createState() => _SwipeToStartButtonState();
}

class _SwipeToStartButtonState extends State<SwipeToStartButton> {
  double _dragPosition = 0.0;
  bool swiped = false;

  @override
  Widget build(BuildContext context) {
    final double maxDrag = MediaQuery.of(context).size.width - 100;

    return Container(
      height: 60.h,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xffE32185),
            Color(0xffE94097),
            Color(0xffEF59A6),
            Color(0xffF36FB3),
            Color(0xffF576B8),
            Color(0xffFB92C8),
          ],
        ),
        borderRadius: BorderRadius.circular(40.r),
      ),
      child: Stack(
        children: [
          Center(
            child: CommonText(
              text:AppTexts.swipeToStartDelivery,
              fontSize: AppDimensions.fontMedium,
              fontWeight: AppFontWeights.semiBold,
              color: AppColors.backGroundColor,
            ),
          ),
          Positioned(
            left: _dragPosition,
            top: 5.h,
            bottom: 5.h,
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                setState(() {
                  _dragPosition += details.delta.dx;
                  if (_dragPosition < 0) _dragPosition = 0;
                  if (_dragPosition > maxDrag) _dragPosition = maxDrag;
                });
              },
              onHorizontalDragEnd: (details) {
                if (_dragPosition > maxDrag * 0.8) {
                  setState(() {
                    _dragPosition = maxDrag;swiped = true;
                  });
                  widget.onSwipe();
                } else {
                  setState(() {
                    _dragPosition = 0;
                  });
                }
              },
              child: Padding(
                padding: EdgeInsets.only(left: 6.0.w,right: 6.0.w),
                child: Container(
                  width: 50.w,
                  height: 50.h,
                  decoration: BoxDecoration(
                    color: AppColors.backGroundColor,
                    shape: BoxShape.circle,
                  ),
                  child:Padding(
                    padding: EdgeInsets.all(8.0.r),
                    child: getSvgImage(ImagePath.swipeArrow),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
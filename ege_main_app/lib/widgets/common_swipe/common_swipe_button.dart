import 'package:ege_main_app/customer/widgets/common_text.dart';
import 'package:ege_main_app/customer/widgets/constant_widget.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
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
            Color(0xFF009637),
            Color(0xFF00A86B),
            Color(0xFF34D399),
            Color(0xFF6EE7B7),
            Color(0xFFA7F3D0),
            Color(0xFFD1FAE5),
          ],
        ),
        borderRadius: BorderRadius.circular(40.r),
      ),
      child: Stack(
        children: [
          Center(
            child: CommonText(
              text:"Swipe to “Start Delivery”",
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
                    child: getSvgImage("swipe-arrow.svg"),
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
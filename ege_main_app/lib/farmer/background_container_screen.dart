import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/bottom_scroll_behavior/bottom_scroll_behavior_widget.dart';

class BackgroundContainer extends StatelessWidget {
  final Widget child;

  const BackgroundContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Image.asset("assets/images/rectangle_demo.png"),
        Container(
          // child: Image.asset("assets/images/rectangle_demo.png"),
          child: Image.asset("assets/images/background.png"),
          // decoration: BoxDecoration(
          //   image: DecorationImage(
          //     image:AssetImage('assets/images/background.png'),
          //     fit: BoxFit.cover,
          //   ),
          // ),
        ),
        // Container(
        //   color: AppColors.blackColor.withOpacity(0.01),
        // ),
        ScrollConfiguration(
            behavior: BottomOnlyBlackGlowBehavior(),
            child: child),
      ],
    );
  }
}

class BackgroundContainerWeb extends StatelessWidget {
  final Widget child;

  const BackgroundContainerWeb({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            constraints: const BoxConstraints(minHeight: 1000), // or 1000.h if using ScreenUtil

            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.2, 0.45, 0.7, 0.9],
                colors: [
                  const Color(0xFF0E9F6E),
                  const Color(0xFF00A86B),
                  const Color(0xFF34D399).withOpacity(0.85),
                  const Color(0xFF6EE7B7).withOpacity(0.6),
                  const Color(0xFFA7F3D0).withOpacity(0.35),
                  // Colors.transparent,
                ],
              ),
              // borderRadius: BorderRadius.circular(40.r),
            ),
          ),
        ),
        ScrollConfiguration(
            behavior: BottomOnlyBlackGlowBehavior(),
            child: child),
      ],
    );
  }
}

import 'package:flutter/material.dart';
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
        Container(
          child: Image.asset("assets/images/background_web.png"),
          // decoration: BoxDecoration(
          //   image: DecorationImage(
          //     image:AssetImage('assets/images/background.png'),
          //     // fit: BoxFit.fill,
          //   ),
          // ),
        ),
        ScrollConfiguration(
            behavior: BottomOnlyBlackGlowBehavior(),
            child: child),
      ],
    );
  }
}

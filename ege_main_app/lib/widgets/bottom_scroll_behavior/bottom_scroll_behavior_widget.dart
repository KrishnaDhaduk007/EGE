import 'package:flutter/material.dart';

import '../../utils/colors.dart';

class BottomOnlyBlackGlowBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails details) {
    return GlowingOverscrollIndicator(
      axisDirection: details.direction,
      color: AppColors.pinkMagenta,
      showLeading: false,
      showTrailing: true,
      child: child,
    );
  }
}
// behavior: ScrollBehavior().copyWith(overscroll: true),

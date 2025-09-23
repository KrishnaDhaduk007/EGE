import 'package:flutter/material.dart';
/// add new N. 01/06
class CustomTabIndicator extends Decoration {
  final double width;
  final double height;
  final double radius;
  final Color color;

  const CustomTabIndicator({
    required this.width,
    required this.height,
    required this.radius,
    required this.color,
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _CustomTabPainter(
      width: width,
      height: height,
      radius: radius,
      color: color,
    );
  }
}

class _CustomTabPainter extends BoxPainter {
  final double width;
  final double height;
  final double radius;
  final Color color;

  _CustomTabPainter({
    required this.width,
    required this.height,
    required this.radius,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration config) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final Offset indicatorOffset = offset +
        Offset((config.size!.width - width) / 2, (config.size!.height - height) / 2); // center

    final Rect rect = Rect.fromLTWH(
      indicatorOffset.dx,
      indicatorOffset.dy,
      width,
      height,
    );

    final RRect rRect = RRect.fromRectAndRadius(rect, Radius.circular(radius));
    canvas.drawRRect(rRect, paint);
  }
}

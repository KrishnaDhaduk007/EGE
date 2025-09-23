import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Custom Rating Bar Widget
class CustomRatingBar extends StatefulWidget {
  final int maxRating;
  final double currentRating;
  final Function(double) onRatingChanged;
  final double size;
  final Color activeColor;
  final Color inactiveColor;
  final bool allowHalfRating;
  final bool isReadOnly;

  const CustomRatingBar({
    Key? key,
    this.maxRating = 5,
    this.currentRating = 0,
    required this.onRatingChanged,
    this.size = 30,
    this.activeColor = Colors.amber,
    this.inactiveColor = Colors.grey,
    this.allowHalfRating = false,
    this.isReadOnly = false,
  }) : super(key: key);

  @override
  State<CustomRatingBar> createState() => _CustomRatingBarState();
}

class _CustomRatingBarState extends State<CustomRatingBar> {
  late double _currentRating;

  @override
  void initState() {
    super.initState();
    _currentRating = widget.currentRating;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(widget.maxRating, (index) {
        return GestureDetector(
          onTap: widget.isReadOnly
              ? null
              : () {
                  setState(() {
                    _currentRating = index + 1.0;
                  });
                  widget.onRatingChanged(_currentRating);
                },
          onPanUpdate: widget.isReadOnly
              ? null
              : (details) {
                  if (!widget.allowHalfRating) return;

                  RenderBox box = context.findRenderObject() as RenderBox;
                  Offset localPosition = box.globalToLocal(details.globalPosition);
                  double starWidth = widget.size;
                  int starIndex = (localPosition.dx / starWidth).floor();
                  double fractionalPart = (localPosition.dx % starWidth) / starWidth;

                  if (starIndex >= 0 && starIndex < widget.maxRating) {
                    double newRating = starIndex + (fractionalPart > 0.5 ? 1.0 : 0.5);
                    if (newRating != _currentRating) {
                      setState(() {
                        _currentRating = newRating;
                      });
                      widget.onRatingChanged(_currentRating);
                    }
                  }
                },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 0.w),
            child: _buildStar(index),
          ),
        );
      }),
    );
  }

  Widget _buildStar(int index) {
    IconData iconData;
    Color color;

    if (index < _currentRating.floor()) {
      iconData = Icons.star;
      color = widget.activeColor;
    } else if (widget.allowHalfRating && index < _currentRating && _currentRating - index >= 0.5) {
      iconData = Icons.star_half;
      color = widget.activeColor;
    } else {
      iconData = Icons.star_border;
      color = widget.inactiveColor;
    }

    return Icon(
      iconData,
      size: widget.size,
      color: color,
    );
  }
}

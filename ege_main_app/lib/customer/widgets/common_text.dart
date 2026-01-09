import 'package:ege_main_app/config/app_config.dart';
import 'package:ege_main_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CommonText extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final TextAlign textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDecoration? decoration;
  final bool videoScreenCheck;
  final bool softWrap;
  final Color? decorationColor;
  final double? decorationThickness;
  final double? letterSpacing;
  final double? textHeight;

  const CommonText({
    super.key,
    required this.text,
    this.fontSize = 16,
    this.fontWeight = FontWeight.normal,
    this.color = AppColors.buttonColor,
    this.textAlign = TextAlign.start,
    this.maxLines,
    this.overflow,
    this.decoration,
    this.videoScreenCheck = false,
    this.softWrap = false,
    this.decorationColor,
    this.decorationThickness,
    this.letterSpacing,
    this.textHeight,
  });

  @override
  Widget build(BuildContext context) {
    TextStyle style;

    try {
      style = GoogleFonts.plusJakartaSans(
        textStyle: TextStyle(fontSize: fontSize.sp, fontWeight: fontWeight, color: videoScreenCheck == true ? AppColors.backGroundColor : color, decoration: decoration, decorationColor: decorationColor, decorationThickness: decorationThickness),
      );
    } catch (_) {
      style =  TextStyle(fontSize: fontSize.sp, fontWeight: fontWeight, color: videoScreenCheck == true ? AppColors.backGroundColor : color, decoration: decoration, decorationColor: decorationColor, decorationThickness: decorationThickness);
    }

    return (AppConfig.appFlavor == AppFlavor.farmer)
        ? Text(
            text,
            textAlign: textAlign,
            maxLines: maxLines,
            overflow: overflow,
            softWrap: softWrap,
            style: TextStyle(
              fontFamily: "GeneralSans",
              fontSize: fontSize.sp,
              height: textHeight,
              fontWeight: fontWeight,
              color: videoScreenCheck == true ? AppColors.backGroundColor : color,
              decoration: decoration,
              letterSpacing: letterSpacing,
              decorationColor: decorationColor,
            ),
          )
        : Text(text, textAlign: textAlign, maxLines: maxLines, overflow: overflow, style: style);
  }
}

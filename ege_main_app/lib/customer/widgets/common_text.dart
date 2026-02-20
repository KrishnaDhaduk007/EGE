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

  double _responsiveFontSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 1440) return fontSize;
    if (width >= 1024) return fontSize * 0.92;
    if (width >= 600) return fontSize;
    return fontSize;
  }

  @override
  Widget build(BuildContext context) {
    final double resolvedFontSize = _responsiveFontSize(context);
    final effectiveColor = videoScreenCheck ? AppColors.backGroundColor : color;

    TextStyle style;
    try {
      style = GoogleFonts.plusJakartaSans(
        textStyle: TextStyle(
          fontSize: resolvedFontSize.sp,
          fontWeight: fontWeight,
          color: effectiveColor,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationThickness: decorationThickness,
          letterSpacing: letterSpacing,
          height: textHeight,
        ),
      );
    } catch (_) {
      style = TextStyle(
        fontSize: resolvedFontSize,
        fontWeight: fontWeight,
        color: effectiveColor,
        decoration: decoration,
        decorationColor: decorationColor,
        decorationThickness: decorationThickness,
        letterSpacing: letterSpacing,
        height: textHeight,
      );
    }

    if (AppConfig.appFlavor == AppFlavor.farmer) {
      return Text(
        text,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        softWrap: softWrap,
        style: TextStyle(
          fontFamily: "GeneralSans",
          fontSize: resolvedFontSize,
          height: textHeight,
          fontWeight: fontWeight,
          color: effectiveColor,
          decoration: decoration,
          letterSpacing: letterSpacing,
          decorationColor: decorationColor,
        ),
      );
    }

    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
      style: style,
    );
  }
}
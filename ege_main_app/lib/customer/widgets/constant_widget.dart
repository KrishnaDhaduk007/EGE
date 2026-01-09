import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

Widget getAssetImage(
  String image, {
  double? width,
  double? height,
  Color? color,
  BoxFit boxFit = BoxFit.contain,
}) {
  return Image.asset(
    Constant.assetImagePath + image,
    color: color,
    width: width?.w,
    height: height?.h,
    fit: boxFit,
    errorBuilder: (context, error, stackTrace) {
      debugPrint('Asset Image Error: $error');
      debugPrint('Image path: ${Constant.assetImagePath + image}');
      return _buildErrorWidget(width?.w ?? 50.w, height?.h ?? 50.h, Icons.image);
    },
  );
}

Widget getSvgImage(
  String image, {
  double? width,
  double? height,
  Color? color,
  BoxFit boxFit = BoxFit.contain,
}) {
  return SvgPicture.asset(
    Constant.svgAssetImagePath + image,
    color: color,
    width: width?.w,
    height: height?.h,
    fit: boxFit,
    placeholderBuilder: (context) => _buildLoadingWidget(width?.w ?? 50.w, height?.h ?? 50.h),
    errorBuilder: (context, error, stackTrace) {
      debugPrint('SVG Error: $error');
      debugPrint('SVG path: ${Constant.svgAssetImagePath + image}');
      return _buildErrorWidget(width?.w ?? 50.w, height?.h ?? 50.h, Icons.image);
    },
  );
}

Widget getNetworkImage(String url, {double? width, double? isLoadingWidth, double? isLoadingHeight, double? height, BoxFit boxFit = BoxFit.cover}) {
  return Image.network(
    url,
    width: width?.w,
    height: height?.h,
    fit: boxFit,
    loadingBuilder: (context, child, loadingProgress) {
      if (loadingProgress == null) return child;
      return _buildLoadingWidget(isLoadingWidth?.w ?? 40.w, isLoadingHeight?.h ?? 40.h);
    },
    errorBuilder: (context, error, stackTrace) {
      debugPrint('Network Image Error: $error');
      return _buildErrorWidget(width?.w ?? 50.w, height?.h ?? 50.h, Icons.broken_image);
    },
  );
}

Widget _buildErrorWidget(double width, double height, IconData icon) {
  final double safeWidth = (width.isFinite) ? width : 50.w;
  final double safeHeight = (height.isFinite) ? height : 50.h;

  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: Colors.grey.withOpacity(0.2),
      borderRadius: BorderRadius.circular(8.r),
      border: Border.all(color: Colors.grey.withOpacity(0.3)),
    ),
    child: Icon(icon, size: ((safeWidth + safeHeight) / 4).clamp(12, 48), color: Colors.blueGrey),
  );
}

Widget _buildLoadingWidget(double width, double height) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: Colors.grey.withOpacity(0.1),
      borderRadius: BorderRadius.circular(8.r),
    ),
    child: Center(
      child: SizedBox(
        width: (width + height) / 6,
        height: (width + height) / 6,
        child: CircularProgressIndicator(strokeWidth: 2.w, color: Colors.blueGrey),
      ),
    ),
  );
}

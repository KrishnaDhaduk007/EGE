// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
//
// Widget getAssetImage(String image,
//     {double? width,
//     double? height,
//     Color? color,
//     BoxFit boxFit = BoxFit.contain}) {
//   return Image.asset(
//     Constant.assetImagePath + image,
//     color: color,
//     width: width?.w,
//     height: height?.h,
//     fit: boxFit,
//   );
// }
//
// Widget getSvgImage(String image,
//     {double? width,
//     double? height,
//     Color? color,
//     BoxFit boxFit = BoxFit.contain}) {
//   return SvgPicture.asset(
//     Constant.svgAssetImagePath + image,
//     color: color,
//     width: width?.w,
//     height: height?.h,
//     fit: boxFit,
//   );
// }
//
// Widget getNetworkImage(String url,
//     {double? width, double? height, BoxFit boxFit = BoxFit.cover}) {
//   return Image.network(
//     url,
//     width: width?.w,
//     height: height?.h,
//     fit: boxFit,
//     loadingBuilder: (context, child, loadingProgress) {
//       if (loadingProgress == null) return child;
//       return Center(child: CircularProgressIndicator());
//     },
//     errorBuilder: (context, error, stackTrace) {
//       return Icon(Icons.broken_image, size: width ?? 50);
//     },
//   );
// }
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

Widget getAssetImage(String image,
    {double? width,
      double? height,
      Color? color,
      BoxFit boxFit = BoxFit.contain}) {
  return Image.asset(
    Constant.assetImagePath + image,
    color: color,
    width: width?.w,
    height: height?.h,
    fit: boxFit,
    errorBuilder: (context, error, stackTrace) {
      debugPrint('Asset Image Error: $error');
      debugPrint('Image path: ${Constant.assetImagePath + image}');
      return _buildErrorWidget(width?.w ?? 50, height?.h ?? 50, Icons.image);
    },
  );
}

Widget getSvgImage(String image,
    {double? width,
      double? height,
      Color? color,
      BoxFit boxFit = BoxFit.contain}) {
  return FutureBuilder<bool>(
    future: _checkAssetExists(Constant.svgAssetImagePath + image),
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return _buildLoadingWidget(width?.w ?? 50, height?.h ?? 50);
      }

      if (snapshot.hasData && snapshot.data == true) {
        return SvgPicture.asset(
          Constant.svgAssetImagePath + image,
          color: color,
          width: width?.w,
          height: height?.h,
          fit: boxFit,
          placeholderBuilder: (context) => _buildLoadingWidget(width?.w ?? 50, height?.h ?? 50),
          errorBuilder: (context, error, stackTrace) {
            debugPrint('SVG Error: $error');
            debugPrint('SVG path: ${Constant.svgAssetImagePath + image}');
            return _buildErrorWidget(width?.w ?? 50, height?.h ?? 50, Icons.image);
          },
        );
      } else {
        debugPrint('SVG Asset not found: ${Constant.svgAssetImagePath + image}');
        // Try alternative paths
        return _buildAlternativeSvg(image, width, height, color, boxFit);
      }
    },
  );
}

Widget _buildAlternativeSvg(String image, double? width, double? height, Color? color, BoxFit boxFit) {
  // Try different possible paths
  final alternativePaths = [
    'assets/svg_image/$image',
    'assets/images/$image',
    'assets/svg/$image',
  ];

  return FutureBuilder<String?>(
    future: _findValidAssetPath(alternativePaths),
    builder: (context, snapshot) {
      if (snapshot.hasData && snapshot.data != null) {
        return SvgPicture.asset(
          snapshot.data!,
          color: color,
          width: width?.w,
          height: height?.h,
          fit: boxFit,
          errorBuilder: (context, error, stackTrace) {
            debugPrint('Alternative SVG Error: $error');
            return _buildErrorWidget(width?.w ?? 50, height?.h ?? 50, Icons.image);
          },
        );
      } else {
        debugPrint('No valid SVG path found for: $image');
        return _buildErrorWidget(width?.w ?? 50, height?.h ?? 50, Icons.broken_image);
      }
    },
  );
}

Widget getNetworkImage(String url,
    {double? width, double? isLoadingWidth,double? isLoadingHeight ,double? height, BoxFit boxFit = BoxFit.cover}) {
  return Image.network(
    url,
    width: width?.w,
    height: height?.h,
    fit: boxFit,
    loadingBuilder: (context, child, loadingProgress) {
      if (loadingProgress == null) return child;
      return _buildLoadingWidget(isLoadingWidth?.w ?? 40, isLoadingHeight?.h ?? 40);
    },
    errorBuilder: (context, error, stackTrace) {
      debugPrint('Network Image Error: $error');
      return _buildErrorWidget(width?.w ?? 50, height?.h ?? 50, Icons.broken_image);
    },
  );
}

// Helper function to check if asset exists
Future<bool> _checkAssetExists(String path) async {
  try {
    await rootBundle.load(path);
    return true;
  } catch (e) {
    debugPrint('Asset check failed for: $path - $e');
    return false;
  }
}

// Helper function to find valid asset path from alternatives
Future<String?> _findValidAssetPath(List<String> paths) async {
  for (String path in paths) {
    if (await _checkAssetExists(path)) {
      return path;
    }
  }
  return null;
}

// Error widget builder
Widget _buildErrorWidget(double width, double height, IconData icon) {
  final double safeWidth = (width.isFinite) ? width : 50;
  final double safeHeight = (height.isFinite) ? height : 50;

  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: Colors.grey.withOpacity(0.2),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: Colors.grey.withOpacity(0.3)),
    ),
    child: Icon(
      icon,
      size: ((safeWidth + safeHeight) / 4).clamp(12, 48), // clamp for safety
      color: Colors.grey,
    ),
  );
}

// Loading widget builder
Widget _buildLoadingWidget(double width, double height) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: Colors.grey.withOpacity(0.1),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Center(
      child: SizedBox(
        width: (width + height) / 6,
        height: (width + height) / 6,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: Colors.grey,
        ),
      ),
    ),
  );
}
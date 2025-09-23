// import 'package:ege_main_app/utils/colors.dart';
// import 'package:ege_main_app/utils/constant.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// class FCustomTextField extends StatefulWidget {
//   final String? hintText;
//   final IconData? prefixIcon;
//   final bool isPassword;
//   final TextEditingController? controller;
//   final TextInputType keyboardType;
//   final String? Function(String?)? validator;
//   final void Function(String)? onChanged;
//   final bool enabled;
//   final Color? borderColor;
//   final Color? focusedBorderColor;
//   final Color? fillColor;
//   final double borderRadius;
//   final EdgeInsetsGeometry? contentPadding;
//   final Color? prefixIconColor;
//   final Color? focusedPrefixIconColor;
//   final FocusNode? focusNode;
//   final Widget? prefixIconWidget;
//   final Widget? suffixIconWidget;
//   final int? maxLines;
//   final bool videoScreen;
//
//   const FCustomTextField({
//     super.key,
//     this.hintText,
//     this.prefixIcon,
//     this.isPassword = false,
//     this.controller,
//     this.keyboardType = TextInputType.text,
//     this.validator,
//     this.onChanged,
//     this.enabled = true,
//     this.borderColor,
//     this.focusedBorderColor,
//     this.fillColor,
//     this.borderRadius = 12,
//     this.contentPadding,
//     this.prefixIconColor,
//     this.focusedPrefixIconColor,
//     this.focusNode,
//     this.prefixIconWidget,
//     this.suffixIconWidget,
//     this.maxLines,
//     this.videoScreen = false,
//   });
//
//   @override
//   State<FCustomTextField> createState() => _FCustomTextFieldState();
// }
//
// class _FCustomTextFieldState extends State<FCustomTextField> {
//   bool _obscureText = true;
//   bool _isFocused = false;
//   late FocusNode _focusNode;
//
//   @override
//   void initState() {
//     super.initState();
//     _focusNode = widget.focusNode ?? FocusNode();
//     _focusNode.addListener(_onFocusChange);
//   }
//
//   void _onFocusChange() {
//     setState(() {
//       _isFocused = _focusNode.hasFocus;
//     });
//   }
//
//   @override
//   void dispose() {
//     if (widget.focusNode == null) {
//       _focusNode.removeListener(_onFocusChange);
//       _focusNode.dispose();
//     }
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // Determine icon colors based on focus state
//     Color prefixIconColor =
//         _isFocused ? (widget.focusedPrefixIconColor ?? AppColors.buttonColor) : (widget.prefixIconColor ?? AppColors.blueLightGray);
//
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(widget.borderRadius),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 4,
//             offset: Offset(0, 2),
//           ),
//         ],
//       ),
//       child: TextFormField(
//         controller: widget.controller,
//         focusNode: _focusNode,
//         obscureText: widget.isPassword ? _obscureText : false,
//         keyboardType: widget.keyboardType,
//         validator: widget.validator,
//         onChanged: widget.onChanged,
//         enabled: widget.enabled,
//         maxLines: widget.maxLines ?? 1,
//         style: TextStyle(
//           fontSize: AppDimensions.fontXMedium.sp,
//           color: widget.videoScreen == true ? AppColors.backGroundColor : Colors.black87,
//           fontWeight: FontWeight.w500,
//         ),
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: widget.fillColor ?? AppColors.textFiledColor,
//           hintText: widget.hintText,
//           hintStyle: TextStyle(
//             color: widget.videoScreen == true ? AppColors.backGroundColor : AppColors.buttonColor,
//             fontSize: AppDimensions.fontXMedium.sp,
//             fontWeight: FontWeight.w400,
//           ),
//           contentPadding: widget.contentPadding ?? EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
//           prefixIcon: widget.prefixIcon != null
//               ? Padding(
//                   padding: EdgeInsets.only(left: 12.w, right: 8.w),
//                   child: Icon(
//                     widget.prefixIcon,
//                     color: prefixIconColor,
//                     size: 20,
//                   ),
//                 )
//               : widget.prefixIconWidget,
//           suffixIcon: widget.isPassword
//               ? Padding(
//                   padding: EdgeInsets.only(right: 12.w),
//                   child: IconButton(
//                     icon: Icon(
//                       _obscureText ? Icons.visibility_off : Icons.visibility,
//                       color: widget.videoScreen == true ? AppColors.backGroundColor : Colors.grey.shade600,
//                       size: 20,
//                     ),
//                     onPressed: () {
//                       setState(() {
//                         _obscureText = !_obscureText;
//                       });
//                     },
//                   ),
//                 )
//               : widget.suffixIconWidget,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(widget.borderRadius),
//             borderSide: BorderSide.none,
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(widget.borderRadius),
//             borderSide: BorderSide.none,
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(widget.borderRadius),
//             borderSide: BorderSide(
//               color: widget.videoScreen == true ? AppColors.backGroundColor : widget.focusedBorderColor ?? AppColors.buttonColor,
//               width: 2,
//             ),
//           ),
//           errorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(widget.borderRadius),
//             borderSide: BorderSide(
//               color: Colors.red.shade400,
//               width: 1.5,
//             ),
//           ),
//           focusedErrorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(widget.borderRadius),
//             borderSide: BorderSide(
//               color: Colors.red.shade400,
//               width: 2,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FCustomTextField extends StatefulWidget {
  final String? hintText;
  final IconData? prefixIcon;
  final bool isPassword;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool enabled;
  final bool readOnly;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? fillColor;
  final double borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final Color? prefixIconColor;
  final Color? focusedPrefixIconColor;
  final FocusNode? focusNode;
  final Widget? prefixIconWidget;
  final Widget? suffixIconWidget;
  final int? maxLines;
  final bool videoScreen;
  final bool fillColorCheck;
  final int? maxLength;
  final int? minLines;
  final Color? suffixIconColor;
  final List<TextInputFormatter>? inputFormatters;

  const FCustomTextField({
    super.key,
    this.hintText,
    this.prefixIcon,
    this.isPassword = false,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.enabled = true,
    this.readOnly = false,
    this.borderColor,
    this.focusedBorderColor,
    this.fillColor,
    this.borderRadius = 12,
    this.contentPadding,
    this.prefixIconColor,
    this.focusedPrefixIconColor,
    this.focusNode,
    this.prefixIconWidget,
    this.suffixIconWidget,
    this.maxLines,
    this.videoScreen = false,
    this.fillColorCheck = false,
    this.maxLength,
    this.minLines,
    this.suffixIconColor,
    this.inputFormatters,
  });

  @override
  State<FCustomTextField> createState() => _FCustomTextFieldState();
}

class _FCustomTextFieldState extends State<FCustomTextField> {
  bool _obscureText = true;
  bool _isFocused = false;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      _focusNode.removeListener(_onFocusChange);
      _focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Determine icon colors based on focus state
    Color prefixIconColor =
        _isFocused ? (widget.focusedPrefixIconColor ?? AppColors.buttonColor) : (widget.prefixIconColor ?? AppColors.blueLightGray);

    return TextFormField(
      controller: widget.controller,
      focusNode: _focusNode,
      obscureText: widget.isPassword ? _obscureText : false,
      keyboardType: widget.keyboardType,
      validator: widget.validator,
      onChanged: widget.onChanged,
      enabled: widget.enabled,
      maxLines: widget.maxLines ?? 1,
      maxLength: widget.maxLength,
      minLines: widget.minLines,
      inputFormatters: widget.inputFormatters,
      style: TextStyle(
        fontSize: AppDimensions.fontXMedium.sp,
        color: widget.fillColorCheck == true
            ? AppColors.buttonColor
            : _isFocused
                ? AppColors.backGroundColor
                : Colors.black87,
        fontWeight: FontWeight.w500,
      ),
      readOnly: widget.readOnly,
      decoration: InputDecoration(
        filled: widget.fillColorCheck == true ? true : !_isFocused, // Only fill when not focused
        fillColor: widget.fillColorCheck == true
            ? widget.fillColor
            : _isFocused
                ? Colors.transparent
                : (widget.fillColor ?? AppColors.textFiledColor),
        hintText: widget.hintText,
        counterText: '',
        hintStyle: TextStyle(
          color: widget.videoScreen == true ? AppColors.backGroundColor : AppColors.buttonColor.withOpacity(0.4),
          fontSize: AppDimensions.fontXMedium.sp,
          fontWeight: FontWeight.w400,
        ),
        contentPadding: widget.contentPadding ?? EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        prefixIcon: widget.prefixIcon != null
            ? Padding(
                padding: EdgeInsets.only(left: 12.w, right: 8.w),
                child: Icon(
                  widget.prefixIcon,
                  color: prefixIconColor,
                  size: 20,
                ),
              )
            : widget.prefixIconWidget,
        suffixIcon: widget.isPassword
            ? Padding(
                padding: EdgeInsets.only(right: 12.w),
                child: IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                    color: widget.suffixIconColor ?? AppColors.backGroundColor,
                    size: 20,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                ),
              )
            : widget.suffixIconWidget,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(
            color: widget.borderColor ?? Colors.transparent,
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(
            color: widget.focusedBorderColor ?? AppColors.backGroundColor,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(
            color: Colors.red.shade400,
            width: 1.5,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(
            color: Colors.red.shade400,
            width: 2,
          ),
        ),
      ),
    );
  }
}

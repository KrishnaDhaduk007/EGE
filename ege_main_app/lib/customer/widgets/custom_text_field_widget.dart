import 'package:ege_main_app/utils/colors.dart';
import 'package:ege_main_app/utils/constant.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatefulWidget {
  final String? hintText;
  final IconData? prefixIcon;
  final bool isPassword;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool enabled;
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
  /// Added 16/09
  final bool readOnly;
  final TextStyle? hintStyle;
  final List<TextInputFormatter>? inputFormatters;
  // final Color? suffixIconColor;
  // final Color? focusedSuffixIconColor;

  const CustomTextField({
    super.key,
    this.hintText,
    this.prefixIcon,
    this.isPassword = false,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.enabled = true,
    this.borderColor,
    this.focusedBorderColor,
    this.fillColor,
    this.borderRadius = 30,
    this.contentPadding,
    this.prefixIconColor,
    this.focusedPrefixIconColor,
    this.focusNode,
    this.prefixIconWidget,
    this.suffixIconWidget,
    this.maxLines,
    this.videoScreen = false,
    this.hintStyle,
    this.inputFormatters,
    this.readOnly = false,
    // this.suffixIconColor,
    // this.focusedSuffixIconColor,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;
  bool _isFocused = false;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Determine icon colors based on focus state
    Color prefixIconColor =
        _isFocused ? (widget.focusedPrefixIconColor ?? AppColors.buttonColor) : (widget.prefixIconColor ?? AppColors.blueLightGray);

    // Color suffixIconColor =
    //     _isFocused ? (widget.focusedSuffixIconColor ?? AppColors.buttonColor) : (widget.suffixIconColor ?? AppColors.blueLightGray);

    return TextFormField(
      controller: widget.controller,
      focusNode: widget.focusNode ?? _focusNode,
      obscureText: widget.isPassword ? _obscureText : false,
      keyboardType: widget.keyboardType,
      validator: widget.validator,
      readOnly: widget.readOnly,
      onChanged: widget.onChanged,
      enabled: widget.enabled,
      maxLines: widget.maxLines ?? 1,
      inputFormatters: widget.inputFormatters,
      style: TextStyle(
        fontSize: AppDimensions.fontXMedium.sp,
        color: widget.videoScreen == true ? AppColors.backGroundColor : AppColors.buttonColor,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: kIsWeb
            ? (widget.fillColor ?? AppColors.gray) // Web-specific fill color
            : widget.fillColor ?? Colors.transparent,
        hintText: widget.hintText,
        hintStyle: widget.hintStyle ?? TextStyle(
          color: widget.videoScreen == true ? AppColors.backGroundColor : AppColors.blueGrey,
          fontSize: AppDimensions.fontXMedium.sp,
        ),
        prefixIcon: widget.prefixIcon != null
            ? Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Icon(
                  widget.prefixIcon,
                  color: prefixIconColor,
                  size: 21,
                ),
              )
            : widget.prefixIconWidget,
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                  color: widget.videoScreen == true ? AppColors.backGroundColor : AppColors.blueLightGray,
                  size: 21,
                ),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              )
            : widget.suffixIconWidget,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(kIsWeb ? 15 : widget.borderRadius),
          borderSide: BorderSide(
            color: widget.borderColor ?? AppColors.lightGray,
            width: 1.5,
          ),
        ),
        enabledBorder: kIsWeb
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.r),
                borderSide: BorderSide(
                  color: Colors.transparent,
                ),
              )
            : OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                borderSide: BorderSide(
                  color: widget.borderColor ?? AppColors.lightGray,
                  width: 1.5,
                ),
              ),
        focusedBorder: kIsWeb
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.r),
                borderSide: BorderSide(
                  color: AppColors.pinkMagenta,
                ),
              )
            : OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                borderSide: BorderSide(
                  color: widget.videoScreen == true ? AppColors.backGroundColor : widget.focusedBorderColor ?? AppColors.pinkMagenta,
                  width: 2,
                ),
              ),
        errorBorder: kIsWeb
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.r),
                borderSide: BorderSide(
                  color: Colors.transparent,
                ),
              )
            : OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                borderSide: const BorderSide(
                  color: Colors.red,
                  width: 1.5,
                ),
              ),
        focusedErrorBorder: kIsWeb
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.r),
                borderSide: BorderSide(
                  color: Colors.transparent,
                ),
              )
            : OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                borderSide: const BorderSide(
                  color: Colors.red,
                  width: 2,
                ),
              ),
      ),
    );
  }
}

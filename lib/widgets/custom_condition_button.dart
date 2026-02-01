
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_button.dart';

class CustomConditionButton extends StatefulWidget {
  final String? buttonText;
  final VoidCallback? buttonOnTap;
  final BoxBorder? buttonBorder;
  final Color? buttonColor;
  final Color? buttonTextColor;

  CustomConditionButton({
    super.key,
    this.buttonText,
    this.buttonOnTap,
    this.buttonBorder,
    this.buttonColor,
    this.buttonTextColor,
  });

  @override
  State<CustomConditionButton> createState() => _CustomConditionButtonState();
}

class _CustomConditionButtonState extends State<CustomConditionButton> {

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      textButton: widget.buttonText ?? "",
      buttonBorder: widget.buttonBorder,
      buttonHeight: 36.h,
      buttonWidth: 160.w,
      fontSize: 14.sp,
      buttonColor: widget.buttonColor,
      ButtonTextColor: widget.buttonTextColor,
      onTap: widget.buttonOnTap,
    );
  }
}

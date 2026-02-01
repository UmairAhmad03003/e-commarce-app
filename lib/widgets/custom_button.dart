import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  final String textButton;
  final VoidCallback? onTap;
  final double? buttonHeight;
  final double? buttonWidth;
  final double? fontSize;
  final List<BoxShadow>? boxShadow;
  final Color? buttonColor;
  final BoxBorder? buttonBorder;
  final Color? ButtonTextColor;
  final bool? isLoading;

  CustomButton({
    super.key,
    required this.textButton,
    this.onTap,
    this.fontSize,
    this.buttonHeight,
    this.buttonWidth,
    this.boxShadow,
    this.buttonColor,
    this.buttonBorder,
    this.ButtonTextColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: buttonHeight,
        width: buttonWidth,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25.r),
          color: buttonColor,
          boxShadow: boxShadow,
          border: buttonBorder,
        ),
        child: Center(
          child:
              isLoading!
                  ? CircularProgressIndicator()
                  : CustomText(
                    text: textButton ?? "",
                    fontSize: fontSize,
                    fontWeight: FontWeight.w500,
                    textColors: ButtonTextColor,
                  ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CustomCartButton extends StatefulWidget {
  final double? buttonHeight;
  final double? buttonWidth;
  final String? buttonText;
  final Color? borderColor;
  final VoidCallback? buttonOnTap;

  CustomCartButton({
    super.key,
    this.buttonText,
    this.buttonWidth,
    this.buttonHeight,
    this.borderColor,
    this.buttonOnTap,
  });

  @override
  State<CustomCartButton> createState() => _CustomCartButtonState();
}

class _CustomCartButtonState extends State<CustomCartButton> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.buttonOnTap,
      child: Container(
        height: widget.buttonHeight,
        width: widget.buttonWidth,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            width: 0.4,
            color: widget.borderColor ?? Colors.transparent,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                text: widget.buttonText ?? "",
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
              Image.asset(
                "assets/icons/drop_down_icon.png",
                height: 16.h,
                width: 16.w,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

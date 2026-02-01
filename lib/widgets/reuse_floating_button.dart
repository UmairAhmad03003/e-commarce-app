import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class ReuseFloatingButton extends StatefulWidget {
  final VoidCallback? onTop;
  const ReuseFloatingButton({super.key,this.onTop});

  @override
  State<ReuseFloatingButton> createState() => _ReuseFloatingButtonState();
}

class _ReuseFloatingButtonState extends State<ReuseFloatingButton> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTop,
      child: Container(
        height: 36.h,
        width: 128.w,
        decoration: BoxDecoration(
          color: Color(0xffDB3022),
          borderRadius: BorderRadius.circular(25.r),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 8.r,
              spreadRadius: 0.r,
              offset: Offset(0.w, 4.h),
            ),
          ],
        ),
        child: Center(
          child: Row(
            children: [
              Image.asset(
                "assets/icons/review_icon.png",
                height: 24.h,
                width: 24.w,
              ),
              SizedBox(width: 6.w),
              CustomText(
                text: "Write a review",
                fontSize: 11.sp,
                fontWeight: FontWeight.w400,
                textColors: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class ReuseDividerText extends StatefulWidget {
  final String? text;
  final VoidCallback? onTap;
  const ReuseDividerText({super.key,this.onTap,this.text});

  @override
  State<ReuseDividerText> createState() => _ReuseDividerTextState();
}

class _ReuseDividerTextState extends State<ReuseDividerText> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 16.h,
        horizontal: 16.w,
      ),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              text: widget.text ?? "",
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
            Icon(Icons.keyboard_arrow_right),
          ],
        ),
      ),
    );
  }
}

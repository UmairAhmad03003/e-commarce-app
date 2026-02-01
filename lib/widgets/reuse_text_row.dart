import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class ReuseTextRow extends StatefulWidget {
  final String? leftSideText;
  final String? rigthSideText;

  const ReuseTextRow({super.key, this.leftSideText, this.rigthSideText});

  @override
  State<ReuseTextRow> createState() => _ReuseTextRowState();
}

class _ReuseTextRowState extends State<ReuseTextRow> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          text: widget.leftSideText ?? "",
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          textColors: Color(0xff9B9B9B),
        ),
        CustomText(
          text: widget.rigthSideText ?? "",
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
        ),
      ],
    );
  }
}

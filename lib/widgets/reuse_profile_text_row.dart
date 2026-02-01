import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class ReuseProfileTextRow extends StatefulWidget {
  final String? title;
  final String? subTitle;
  final VoidCallback? onPressedIcon;

  const ReuseProfileTextRow({
    super.key,
    this.subTitle,
    this.title,
    this.onPressedIcon,
  });

  @override
  State<ReuseProfileTextRow> createState() => _ReuseProfileTextRowState();
}

class _ReuseProfileTextRowState extends State<ReuseProfileTextRow> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: widget.title ?? "",
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
            SizedBox(height: 10.h),
            CustomText(
              text: widget.subTitle ?? "",
              fontSize: 11.sp,
              fontWeight: FontWeight.w400,
              textColors: Colors.grey,
            ),
          ],
        ),
        IconButton(
          onPressed: widget.onPressedIcon,
          icon: Icon(Icons.keyboard_arrow_right, color: Colors.grey),
        ),
      ],
    );
  }
}

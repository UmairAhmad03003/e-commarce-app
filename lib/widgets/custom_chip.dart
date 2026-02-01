import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CustomChip extends StatefulWidget {
  String? chipText;

  CustomChip({super.key,this.chipText});

  @override
  State<CustomChip> createState() => _CustomChipState();
}

class _CustomChipState extends State<CustomChip> {
  @override
  Widget build(BuildContext context) {
    return Chip(
      label: CustomText(
        text: widget.chipText,
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        textColors: Colors.white,
      ),
      backgroundColor: Colors.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(29.r),
      ),
    );
  }
}

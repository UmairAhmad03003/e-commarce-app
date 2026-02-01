import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class ReuseAddRemoveButton extends StatefulWidget {
  VoidCallback? addBagItemOnTap;
  VoidCallback? removeBagItemOnTap;
  final String? itemQauntity;

  ReuseAddRemoveButton({
    super.key,
    this.addBagItemOnTap,
    this.removeBagItemOnTap,
    this.itemQauntity,
  });

  @override
  State<ReuseAddRemoveButton> createState() => _ReuseAddRemoveButtonState();
}

class _ReuseAddRemoveButtonState extends State<ReuseAddRemoveButton> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: widget.removeBagItemOnTap,
          child: Container(
            height: 36.h,
            width: 36.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 8.r,
                  spreadRadius: 0.r,
                  offset: Offset(0.w, 4.h),
                ),
              ],
            ),
            child: Center(child: Icon(Icons.remove, color: Colors.grey)),
          ),
        ),
        SizedBox(width: 16.w),
        CustomText(text: widget.itemQauntity ?? ""),
        SizedBox(width: 16.w),
        InkWell(
          onTap: widget.addBagItemOnTap,
          child: Container(
            height: 36.h,
            width: 36.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 8.r,
                  spreadRadius: 0.r,
                  offset: Offset(0.w, 4.h),
                ),
              ],
            ),
            child: Center(child: Icon(Icons.add, color: Colors.grey)),
          ),
        ),
      ],
    );
  }
}

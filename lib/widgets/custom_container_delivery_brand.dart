
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CustomContainerDeliveryBrand extends StatefulWidget {
  final String? brandImage;
  final String? brandDeliveryTimeAndDate;

  const CustomContainerDeliveryBrand({
    super.key,
    this.brandDeliveryTimeAndDate,
    this.brandImage,
  });

  @override
  State<CustomContainerDeliveryBrand> createState() =>
      _CustomContainerDeliveryBrandState();
}

class _CustomContainerDeliveryBrandState
    extends State<CustomContainerDeliveryBrand> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72.h,
      width: 100.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 25.r,
            spreadRadius: 0.r,
            offset: Offset(0.w, 1.h),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(widget.brandImage ?? "", height: 30.h, width: 81.w),
          SizedBox(height: 5.h),
          CustomText(
            text: widget.brandDeliveryTimeAndDate ?? "",
            fontSize: 11.sp,
            fontWeight: FontWeight.w400,
            textColors: Color(0xff9B9B9B),
          ),
        ],
      ),
    );
  }
}

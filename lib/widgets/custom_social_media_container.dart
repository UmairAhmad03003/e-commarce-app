import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSocialMediaContainer extends StatefulWidget {
  final String containerIcon;
  const CustomSocialMediaContainer({super.key,required this.containerIcon});

  @override
  State<CustomSocialMediaContainer> createState() =>
      _CustomSocialMediaContainerState();
}

class _CustomSocialMediaContainerState
    extends State<CustomSocialMediaContainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64.h,
      width: 92.w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color:  Color(0xff0000000D),
            blurRadius: 8.r,
            spreadRadius: 0.r,
            offset: Offset(0.h, 1.h),
          ),
        ],
      ),
      child: Center(
        child: Image.asset(
          widget.containerIcon,
          height: 24.h,
          width: 23.5.w,
        ),
      ),
    );
  }
}

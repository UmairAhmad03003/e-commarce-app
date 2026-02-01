import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomFloatingButton extends StatefulWidget {
  final VoidCallback? onTap;
  const CustomFloatingButton({super.key,this.onTap});

  @override
  State<CustomFloatingButton> createState() => _CustomFloatingButtonState();
}

class _CustomFloatingButtonState extends State<CustomFloatingButton> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        height: 36.h,
        width: 36.w,
        decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.black),
        child: Center(child: Icon(Icons.add, color: Colors.white)),
      ),
    );
  }
}

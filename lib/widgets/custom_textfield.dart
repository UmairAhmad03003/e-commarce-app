import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextfield extends StatefulWidget {
  final String? lebalEmail;
  final String? hintText;
  final Color? hintTextColor;
  final Icon? suffixIcon;
  final TextEditingController? controller;
  final bool obsecureText;
  final double? hintTextPadingVertical;
  final TextInputType? keyboardType;
  final Widget? suffixWidget;

  const CustomTextfield({
    super.key,
    this.lebalEmail,
    this.hintText,
    this.hintTextColor,
    this.suffixIcon,
    this.controller,
    required this.obsecureText,
    this.hintTextPadingVertical,
    this.keyboardType,
    this.suffixWidget,
  });

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8.r,
            spreadRadius: 0.r,
            offset: Offset(0, 1.h),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 15.w,
          vertical: widget.hintTextPadingVertical ?? 0,
        ),
        child: Center(
          child: TextFormField(
            keyboardType: widget.keyboardType,
            obscureText: widget.obsecureText,
            controller: widget.controller,
            decoration: InputDecoration(
              hintText: widget.hintText,
              labelText: widget.lebalEmail,
              suffix: Transform.translate(
                offset: Offset(0.w, 8.h),
                child: widget.suffixWidget,
              ),
              labelStyle: GoogleFonts.poppins(
                fontSize: 11.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff9B9B9B),
              ),
              floatingLabelBehavior: FloatingLabelBehavior.always,
              hintStyle: GoogleFonts.poppins(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: widget.hintTextColor,
              ),
              suffixIcon: widget.suffixIcon,
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
          ),
        ),
      ),
    );
  }
}

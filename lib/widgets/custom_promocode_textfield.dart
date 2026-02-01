import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomPromocodeTextfield extends StatefulWidget {
  VoidCallback? onTap;

  CustomPromocodeTextfield({super.key, this.onTap});

  @override
  State<CustomPromocodeTextfield> createState() =>
      _CustomPromocodeTextfieldState();
}

class _CustomPromocodeTextfieldState extends State<CustomPromocodeTextfield> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8.r,
            spreadRadius: 0.r,
            offset: Offset(0.w, 1.h),
          ),
        ],
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8.r),
          bottomLeft: Radius.circular(8.r),
          topRight: Radius.circular(35.r),
          bottomRight: Radius.circular(35.r),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 0,
            child: InkWell(
              onTap: widget.onTap,
              child: Container(
                height: 45.h,
                width: 45.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black,
                ),
                child: Center(
                  child: Icon(
                    Icons.arrow_forward_outlined,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 20, top: 12.h),
            child: TextFormField(
              decoration: InputDecoration(
                hintText: "Enter your promo code",
                hintStyle: GoogleFonts.poppins(
                  color: Color(0xff9B9B9B),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
                enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
                disabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

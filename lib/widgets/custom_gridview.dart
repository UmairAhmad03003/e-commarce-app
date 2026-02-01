import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'custom_text.dart';

class CustomGridview extends StatefulWidget {
  String? itemImage;
  String? itemBannerText;
  String? itemBrandName;
  String? itemName;

  CustomGridview({
    super.key,
    this.itemImage,
    this.itemBannerText,
    this.itemBrandName,
    this.itemName,
  });

  @override
  State<CustomGridview> createState() => _CustomGridviewState();
}

class _CustomGridviewState extends State<CustomGridview> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Image.asset(
                widget.itemImage ?? "",
                height: 184.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 8.h,
                left: 8.w,
                child: Container(
                  height: 24.h,
                  width: 40.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(29.r),
                    color: Colors.red,
                  ),
                  child: Center(
                    child: CustomText(
                      text: widget.itemBannerText ?? "",
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      textColors: Colors.white,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: -15,
                right: -1,
                child: Container(
                  height: 36.h,
                  width: 36.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xffDB3022),
                  ),
                  child: Center(
                    child: Image.asset(
                      "assets/icons/fav_bag_icon.png",
                      height: 24.h,
                      width: 24.w,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 7.h),
          Row(
            children: [
              RatingBar.builder(
                itemSize: 14.w,
                itemCount: 5,
                allowHalfRating: false,
                itemBuilder: (context, index) {
                  return Icon(Icons.star, color: Colors.amber);
                },
                onRatingUpdate: (rating) {},
              ),
            ],
          ),
          CustomText(
            text: widget.itemBrandName ?? "",
            fontSize: 11.sp,
            fontWeight: FontWeight.w400,
            textColors: Color(0xff9B9B9B),
          ),
          CustomText(
            text: widget.itemName ?? "",
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
          ),
          Row(
            children: [
              RichText(text: TextSpan(children: [
                TextSpan(
                    text: "color: ",
                    style: GoogleFonts.poppins(color: Colors.grey)
                ),
                TextSpan(
                    text: "blue",
                    style: TextStyle(color: Colors.black)
                ),
              ])),
              SizedBox(width: 19.w),
              RichText(text: TextSpan(children: [
                TextSpan(
                    text: "color: ",
                    style: GoogleFonts.poppins(color: Colors.grey)
                ),
                TextSpan(
                    text: "blue",
                    style: TextStyle(color: Colors.black)
                ),
              ])),
            ],
          ),
          CustomText(
            text: "46\$",
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
        ],
      ),
    );
  }
}

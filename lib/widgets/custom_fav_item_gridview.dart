import 'package:e_com_project/widgets/reuse_textspan.dart';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'custom_text.dart';

class CustomFavItemGridview extends StatefulWidget {
  final String? itemImage;
  final Color? bannerColor;
  final String? bannerText;
  final Color? bannerTextColor;
  final Function(double)? updateRatingOnTap;
  final double? rating;
  final String? ratingCountText;
  final String? brandName;
  final String? itemName;
  final String? price;
  final String? newPrice;
  final TextDecoration? textDecoration;
  final String? itemColor;
  final String? itemSize;

  const CustomFavItemGridview({
    super.key,
    this.itemImage,
    this.bannerColor,
    this.bannerText,
    this.bannerTextColor,
    this.rating,
    this.updateRatingOnTap,
    this.ratingCountText,
    this.brandName,
    this.itemName,
    this.newPrice,
    this.price,
    this.textDecoration,
    this.itemSize,
    this.itemColor,
  });

  @override
  State<CustomFavItemGridview> createState() => _CustomFavItemGridviewState();
}

class _CustomFavItemGridviewState extends State<CustomFavItemGridview> {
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
                    color: widget.bannerColor,
                  ),
                  child: Center(
                    child: CustomText(
                      text: widget.bannerText,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      textColors: widget.bannerTextColor,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: -10,
                top: -10,
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.close, color: Colors.grey),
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
                initialRating: widget.rating!,
                itemSize: 14.w,
                itemCount: 5,
                allowHalfRating: false,
                unratedColor: Colors.grey.shade300,
                itemBuilder: (context, index) {
                  return Icon(Icons.star, color: Colors.amber);
                },
                onRatingUpdate: widget.updateRatingOnTap!,
              ),
              CustomText(
                text: widget.ratingCountText ?? "",
                fontSize: 10.sp,
                fontWeight: FontWeight.w400,
                textColors: Colors.grey,
              ),
            ],
          ),
          CustomText(
            text: widget.brandName ?? "",
            fontSize: 11.sp,
            fontWeight: FontWeight.w400,
            textColors: Color(0xff9B9B9B),
          ),
          CustomText(
            text: widget.itemName ?? "",
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
          ),
          //item color nd size.....
          Wrap(
            spacing: 19.w,
            children: [
              ReuseTextspan(
                itemColor: widget.itemColor ?? "",
                itemSize: widget.itemSize ?? "",
              ),
            ],
          ),
          Row(
            children: [
              CustomText(
                text: widget.price,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                textDecoration: widget.textDecoration,
              ),
              SizedBox(width: 5.w),
              CustomText(
                text: widget.newPrice,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                textColors: Color(0xffDB3022),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

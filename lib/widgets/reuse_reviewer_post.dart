import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_ratingbar.dart';
import 'custom_text.dart';

class ReuseReviewerPost extends StatefulWidget {
  final double? rating;
  final ValueChanged<double>? onRatingUpdate;
  final bool? isLike;
  final VoidCallback? isLikeOnTap;

  const ReuseReviewerPost({
    super.key,
    this.onRatingUpdate,
    this.rating,
    this.isLike,
    this.isLikeOnTap,
  });

  @override
  State<ReuseReviewerPost> createState() => _ReuseReviewerPostState();
}

class _ReuseReviewerPostState extends State<ReuseReviewerPost> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 400.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.r),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade300,
                blurRadius: 25.r,
                spreadRadius: 0.r,
                offset: Offset(0.w, 1.h),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 23.h),
                CustomText(
                  text: "Helene Moore",
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: 8.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomRatingbar(
                      rating: widget.rating,
                      onRatingUpdate: widget.onRatingUpdate,
                    ),
                    CustomText(
                      text: "June 5, 2019",
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
                SizedBox(height: 11.h),
                CustomText(
                  text:
                  "The dress is great! Very classy and\n"
                      " comfortable. It fit perfectly! I'm 5'7 and\n"
                      " 130 pounds. I am a 34B chest.This dress\n "
                      "would be too long for those who are\n"
                      "shorter but could be hemmed. I wouldn't\n"
                      " recommend it for those big chested as I\n"
                      " am smaller chested and it fit me\n"
                      " perfectly. The underarms were not too\n"
                      " wide and the dress was made well.",
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 5.h),
                      child: CustomText(
                        text: "Helpful",
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        textColors: Colors.grey,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    InkWell(
                      onTap: widget.isLikeOnTap,
                      child: Icon(
                        Icons.thumb_up_alt,
                        color: widget.isLike! ? Colors.blue : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: -20,
          left: -20,
          child: Container(
            height: 44.h,
            width: 44.w,
            decoration: BoxDecoration(shape: BoxShape.circle),
            child: Image.asset(
              "assets/images/reviewer_pic.png",
              height: 32.h,
              width: 32.w,
            ),
          ),
        ),
      ],
    );
  }
}

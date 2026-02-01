
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'custom_button.dart';
import 'custom_text.dart';

class CustomListContainer extends StatefulWidget {
  final String? listImage;
  final String? oldPrice;
  final String? newPrice;
  final Color? newPriceColor;
  final String? bannerText;
  final Color? bannerColor;
  final TextDecoration? textDecoration;
  final String? itemName;
  final String? itemSubName;
  VoidCallback? imageOnTap;

   CustomListContainer({
    super.key,
    this.newPriceColor,
    this.textDecoration,
    this.bannerColor,
    this.bannerText,
    this.listImage,
    this.newPrice,
    this.oldPrice,
    this.itemName,
    this.itemSubName,
    this.imageOnTap,
  });

  @override
  State<CustomListContainer> createState() => _CustomListContainerState();
}

class _CustomListContainerState extends State<CustomListContainer> {
  bool isFavorite = false;
  double _rating = 0.0;


  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150.w,
      height: 290.h,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15.r)),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                GestureDetector(
                  onTap: widget.imageOnTap,
                  child: CachedNetworkImage(
                    imageUrl: widget.listImage ?? "",
                    errorWidget: (context,url,error){
                      return Icon(Icons.error_outline_outlined);
                    },
                    placeholder: (context, url) {
                      return CircularProgressIndicator();
                    },
                    height: 184.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8.h,
                  left: 9.w,
                  child: CustomButton(
                    buttonColor: widget.bannerColor,
                    textButton: widget.bannerText!,
                    ButtonTextColor: Colors.white,
                    buttonHeight: 24.h,
                    buttonWidth: 40.w,
                    fontSize: 11.sp,
                  ),
                ),
                Positioned(
                  bottom: -10.h,
                  right: 0.w,
                  child: Container(
                    height: 36.h,
                    width: 36.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade500,
                          blurRadius: 4.r,
                          spreadRadius: 0.r,
                          offset: Offset(0.h, 4.w),
                        ),
                      ],
                    ),
                    child: Center(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isFavorite = !isFavorite;
                          });
                        },
                        child: Image.asset(
                          isFavorite == false
                              ? "assets/icons/fav_icon.png.png"
                              : "assets/icons/selected_fav_icon.png",
                          height: 24.h,
                          width: 24.w,
                        ),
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
                  initialRating: _rating,
                  itemCount: 5,
                  allowHalfRating: false,
                  direction: Axis.horizontal,
                  minRating: 1,
                  itemSize: 14.w,
                  unratedColor: Colors.grey.shade300,
                  itemBuilder: (context, index) {
                    return Icon(Icons.star, color: Colors.amber);
                  },
                  onRatingUpdate: (rating) {
                    setState(() {
                      _rating = rating;
                    });
                  },
                ),
                SizedBox(width: 4.w),
                Text(
                  "(${_rating.toStringAsFixed(0)})",
                  style: GoogleFonts.poppins(color: Colors.grey),
                ),
              ],
            ),
            CustomText(
              text: widget.itemName ?? "",
              fontSize: 11.sp,
              fontWeight: FontWeight.w400,
              textColors: Colors.grey,
            ),
            CustomText(
              text: widget.itemSubName ?? "",
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
            Row(
              children: [
                CustomText(
                  text: widget.oldPrice ?? "",
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  textColors: Colors.grey,
                  textDecoration: widget.textDecoration,
                ),
                SizedBox(width: 5.w),
                CustomText(
                  text: widget.newPrice ?? "",
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  textColors: widget.newPriceColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

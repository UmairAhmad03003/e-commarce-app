import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';

class GetClientReviewSheet extends StatefulWidget {
  final double? rating;
  final Function(double)? ratingUpdateOnTap;
  final TextEditingController? reviewController;
  final VoidCallback? sendReviewOnTap;
  final VoidCallback? addImageOnTap;
  List<File>? selectedImages;

  GetClientReviewSheet({
    super.key,
    this.rating,
    this.ratingUpdateOnTap,
    this.addImageOnTap,
    this.reviewController,
    this.sendReviewOnTap,
    this.selectedImages,
  });

  @override
  State<GetClientReviewSheet> createState() => _GetClientReviewSheetState();
}

class _GetClientReviewSheetState extends State<GetClientReviewSheet> {
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      maxChildSize: 0.85,
      minChildSize: 0.70,
      initialChildSize: 0.85,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          height: 630.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(34.r),
              topRight: Radius.circular(34.r),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: SingleChildScrollView(
              clipBehavior: Clip.none,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 14.h),
                  Center(
                    child: Container(
                      height: 6.h,
                      width: 60.w,
                      decoration: BoxDecoration(
                        color: Color(0xff9B9B9B),
                        borderRadius: BorderRadius.circular(3.r),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Center(
                    child: CustomText(
                      text: "What is you rate?",
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Center(
                    child: RatingBar.builder(
                      itemCount: 5,
                      initialRating: widget.rating!,
                      allowHalfRating: false,
                      unratedColor: Colors.grey.shade300,
                      itemPadding: EdgeInsets.symmetric(horizontal: 8.w),
                      itemBuilder: (context, index) {
                        return Icon(Icons.star, color: Colors.amber);
                      },
                      onRatingUpdate: widget.ratingUpdateOnTap!,
                    ),
                  ),
                  SizedBox(height: 33.h),
                  Center(
                    child: CustomText(
                      text:
                          "Please share your opinion\n"
                          "        about the product",
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 18.h),
                  Container(
                    height: 154.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade300,
                          spreadRadius: 0.r,
                          blurRadius: 8.r,
                          offset: Offset(0.w, 1.h),
                        ),
                      ],
                    ),
                    child: TextFormField(
                      maxLines: 5,
                      controller: widget.reviewController,
                      decoration: InputDecoration(
                        hintText: "Your review",
                        hintStyle: GoogleFonts.poppins(
                          color: Color(0xff9B9B9B),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 36.h),
                  SizedBox(
                    height: 104.h,
                    child: ListView.builder(
                      clipBehavior: Clip.none,
                      itemCount: widget.selectedImages!.length + 1,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        if (index == widget.selectedImages!.length) {
                          return Padding(
                            padding: EdgeInsets.only(left: 16.w),
                            child: InkWell(
                              onTap: widget.addImageOnTap,
                              child: Container(
                                height: 104.h,
                                width: 104.w,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(4.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.shade300,
                                      blurRadius: 16.r,
                                      spreadRadius: 0.r,
                                      offset: Offset(0.w, 1.h),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 52.h,
                                      width: 52.w,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color(0xffDB3022),
                                      ),
                                      child: Center(
                                        child: Icon(
                                          Icons.camera_alt,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 12.h),
                                    CustomText(
                                      text: "Add your photos",
                                      fontSize: 9.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        } else {
                          return Padding(
                            padding: EdgeInsets.only(left: 8.w),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4.r),
                              child: Image.file(
                                widget.selectedImages![index],
                                height: 104.h,
                                width: 104.w,
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                  SizedBox(height: 35.h),
                  CustomButton(
                    onTap: widget.sendReviewOnTap,
                    textButton: "SEND REVIEW",
                    fontSize: 14.sp,
                    buttonWidth: double.infinity,
                    buttonHeight: 48.h,
                    ButtonTextColor: Colors.white,
                    buttonColor: Color(0xffDB3022),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

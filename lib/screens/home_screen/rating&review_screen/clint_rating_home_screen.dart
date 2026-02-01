import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../functions/get_clint_review_sheet.dart';
import '../../../widgets/custom_floating_button.dart';
import '../../../widgets/custom_text.dart';
import '../../../widgets/reuse_floating_button.dart';
import '../../../widgets/reuse_rating_review_row.dart';
import '../../../widgets/reuse_reviewer_post.dart';

class RatingReviewHomeScreen extends StatefulWidget {
  const RatingReviewHomeScreen({super.key});

  @override
  State<RatingReviewHomeScreen> createState() => _RatingReviewHomeScreenState();
}

class _RatingReviewHomeScreenState extends State<RatingReviewHomeScreen> {

  final ImagePicker _imagePicker = ImagePicker();
  List<File> _selectedImages = [];

  Future<void> _getImages() async {
    final List<XFile>? selectFiles = await _imagePicker.pickMultiImage();
    if (selectFiles != null && selectFiles.isNotEmpty) {
      setState(() {
        _selectedImages =
            selectFiles.map((xfile) {
              return File(xfile.path);
            }).toList();
      });
    }
  }

  bool isSwitched = false;
  final double _rating = 0;
  bool _isLike = false;
  double _isRatingSheet = 0;
  bool _isCheck = false;

  void _getClientReviewsSheet(buildContext, context) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return GetClientReviewSheet(
          rating: _rating,
          addImageOnTap: _getImages,
          selectedImages: _selectedImages,
          ratingUpdateOnTap: (updateRating) {
            setState(() {
              _isRatingSheet = updateRating;
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back_ios)),
        backgroundColor: Colors.white,
      ),
      backgroundColor: Color(0xffF9F9F9),
      // Floating Action Button...
      floatingActionButton: ReuseFloatingButton(
       onTop: (){
         _getClientReviewsSheet(BuildContext,context);
       },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          clipBehavior: Clip.none,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),
              CustomText(
                text: "Rating&Reviews",
                fontSize: 34.sp,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: 41.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      CustomText(
                        text: "4.3",
                        fontSize: 44.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      CustomText(
                        text: "23 ratings",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        textColors: Colors.grey,
                      ),
                    ],
                  ),
                  // rating and review ranking ....
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ReuseRatingReviewRow(
                        rating: _rating,
                        onRatingUpdate: (rating) {
                          setState(() {
                            _isRatingSheet = rating;
                          });
                        },
                        ratingReviewText: "12",
                      ),
                      ReuseRatingReviewRow(
                        rating: _rating,
                        onRatingUpdate: (rating) {
                          setState(() {
                            _isRatingSheet = rating;
                          });
                        },
                        ratingReviewText: "5",
                      ),
                      ReuseRatingReviewRow(
                        rating: _rating,
                        onRatingUpdate: (rating) {
                          setState(() {
                            _isRatingSheet = rating;
                          });
                        },
                        ratingReviewText: "4",
                      ),
                      ReuseRatingReviewRow(
                        rating: _rating,
                        onRatingUpdate: (rating) {
                          setState(() {
                            _isRatingSheet = rating;
                          });
                        },
                        ratingReviewText: "2",
                      ),
                      ReuseRatingReviewRow(
                        rating: _rating,
                        onRatingUpdate: (rating) {
                          setState(() {
                            _isRatingSheet = rating;
                          });
                        },
                        ratingReviewText: "0",
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 34.h),
              Row(
                children: [
                  CustomText(
                    text: "8 reviews",
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  Spacer(),
                  Checkbox(
                    activeColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    side: BorderSide(width: 2.w, color: Colors.grey),
                    value: isSwitched,
                    onChanged: (newValue) {
                      setState(() {
                        isSwitched = newValue!;
                      });
                    },
                  ),
                  CustomText(
                    text: "With photo",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
              SizedBox(height: 28.h),
              // user post ....
              ReuseReviewerPost(
                rating: _rating,
                onRatingUpdate: (updateRating) {
                  setState(() {
                    _isRatingSheet = updateRating;
                  });
                },
                isLike: _isLike,
                isLikeOnTap: () {
                  setState(() {
                    _isLike = !_isLike;
                  });
                },
              ),
              SizedBox(height: 20.h),
              // user post ....
              ReuseReviewerPost(
                rating: _rating,
                onRatingUpdate: (updateRating) {
                  setState(() {
                    _isRatingSheet = updateRating;
                  });
                },
                isLike: _isCheck,
                isLikeOnTap: () {
                  setState(() {
                    _isCheck = !_isCheck;
                  });
                },
              ),
              SizedBox(height: 70.h),
            ],
          ),
        ),
      ),
    );
  }
}

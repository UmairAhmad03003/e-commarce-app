import 'package:e_com_project/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/custom_carousel_slider.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/reuse_divider_text.dart';
import '../../widgets/reuse_ratingbar.dart';

class EComAdminCardScreen extends StatefulWidget {
  final product;

  EComAdminCardScreen({super.key, this.product});

  @override
  State<EComAdminCardScreen> createState() => _EComAdminCardScreenState();
}

class _EComAdminCardScreenState extends State<EComAdminCardScreen> {


  double _rating = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(widget.product["title"],),
        backgroundColor: Colors.amber,
        centerTitle: true,
        toolbarHeight: 60.h,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_outlined),
        ),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.share))],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          clipBehavior: Clip.none,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ResuseCarouselSlider(image: widget.product["images"]),
              SizedBox(height: 22.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      text: widget.product["title"],
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    CustomText(
                      text:widget.product["price"],
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: CustomText(
                  text: widget.product["category"],
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w400,
                  textColors: Colors.grey,
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  ReuseRatingBar(
                    rating: _rating,
                    onRatingUpdate: (rating) {
                      setState(() {
                        _rating = rating;
                      });
                    },
                  ),
                  CustomText(
                    text: "(${_rating})",
                    textColors: Colors.grey,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: CustomText(
                  text:widget.product["description"],
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  textColors: Colors.grey,
                ),
              ),
              SizedBox(height: 15.h),
              Divider(thickness: 0.4.h, color: Color(0xff9B9B9B)),
              ReuseDividerText(text: "Item details", onTap: () {}),
              Divider(thickness: 0.4.h, color: Color(0xff9B9B9B)),
              ReuseDividerText(text: "Reviews"),
              Divider(thickness: 0.4.h, color: Color(0xff9B9B9B)),
              ReuseDividerText(text: "Support"),
              Divider(thickness: 0.4.h, color: Color(0xff9B9B9B)),
              SizedBox(height: 20.h),
              CustomButton(
                textButton: 'Edit Product',
                onTap: () {},
                buttonHeight: 50,
                buttonWidth: double.infinity,
                buttonColor: Color(0xffDB3022),
                fontSize: 14.sp,
                ButtonTextColor: Colors.white,
              ),
              SizedBox(height: 20.h),
              CustomButton(
                textButton: 'Delete Product',
                onTap: () {},
                buttonHeight: 50,
                buttonWidth: double.infinity,
                buttonColor: Colors.white,
                fontSize: 14.sp,
                ButtonTextColor: Color(0xffDB3022),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade200,
                    spreadRadius: 2.r,
                    blurRadius: 1,
                  ),
                ],
              ),
              SizedBox(height: 50.h),
            ],
          ),
        ),
      ),
    );
  }
}

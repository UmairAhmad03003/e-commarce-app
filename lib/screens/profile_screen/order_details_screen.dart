
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../widgets/custom_appbar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_richtext.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/reuse_textspan.dart';

class OrderDetails extends StatefulWidget {
  const OrderDetails({super.key});

  @override
  State<OrderDetails> createState() => _OrderDetailsState();
}

class _OrderDetailsState extends State<OrderDetails> {
  bool _isCheck = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppbar(
              appBarText: "Order Details",
              appBarActionIcon: Icons.search,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: "Order №1947034",
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      CustomText(
                        text: "05-12-2019",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        textColors: Colors.grey,
                      ),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  Row(
                    children: [
                      CustomText(
                        text: "Tracking number:",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        textColors: Colors.grey,
                      ),
                      SizedBox(width: 10),
                      CustomText(
                        text: "IW3475453455",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      Spacer(),
                      CustomText(
                        text: "Delivered",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        textColors: Colors.green,
                      ),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  CustomText(
                    text: "3 items",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),

                  SizedBox(
                    height: 360.h,
                    width: double.infinity,
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 24.h),
                          child: Container(
                            height: 104.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.shade300,
                                  blurRadius: 25.r,
                                  spreadRadius: 0.r,
                                  offset: Offset(0.w, 1.h),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  "assets/images/summer_sale_dp.png",
                                  height: 104.h,
                                  width: 104.w,
                                  fit: BoxFit.cover,
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12.w,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 11.h),
                                      CustomText(
                                        text: "Pullover",
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      CustomText(
                                        text: "Mango",
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w400,
                                        textColors: Colors.grey,
                                      ),
                                      SizedBox(height: 3),
                                      ReuseTextspan(
                                        itemColor: "Grey",
                                        itemSize: "L",
                                      ),
                                      Row(
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: "Units: ",
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: "1",
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: 142.w),
                                          CustomText(
                                            text: "51\$",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 34.h),
                  CustomText(
                    text: "Order information",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: 15.h),
                  CustomRichtext(
                    titleText: "Shipping Address:  ",
                    titleFontSize: 14.sp,
                    titleColor: Colors.grey,
                    subTitleText:
                    "3 Newbridge Court,Chino Hills\n"
                        "                                    CA 91709, United States",
                    subTitleFontSize: 14.sp,
                    subTitleColor: Colors.black,
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    children: [
                      CustomText(
                        text: "Payment method:",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        textColors: Colors.grey,
                      ),
                      SizedBox(width: 12.w),
                      Image.asset(
                        "assets/images/master_card.png",
                        height: 25.h,
                        width: 32.w,
                      ),
                      SizedBox(width: 15.w),
                      CustomText(
                        text: "**** **** **** 3947",
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  CustomRichtext(
                    titleText: "Delivery method:    ",
                    titleFontSize: 14.sp,
                    titleColor: Colors.grey,
                    subTitleText: "FedEx, 3 days, 15\$",
                    subTitleFontSize: 14,
                    subTitleColor: Colors.black,
                  ),
                  SizedBox(height: 24.h),
                  CustomRichtext(
                    titleText: "Discount:                 ",
                    titleFontSize: 14.sp,
                    titleColor: Colors.grey,
                    subTitleText: "10%, Personal promo code",
                    subTitleFontSize: 14,
                    subTitleColor: Colors.black,
                  ),
                  SizedBox(height: 24.h),
                  CustomRichtext(
                    titleText: "Total Amount:                 ",
                    titleFontSize: 14.sp,
                    titleColor: Colors.grey,
                    subTitleText: "133\$",
                    subTitleFontSize: 14,
                    subTitleColor: Colors.black,
                  ),
                  SizedBox(height: 34.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _isCheck = true;
                          });
                        },
                        child: CustomButton(
                          textButton: "Reorder",
                          fontSize: 14.sp,
                          buttonHeight: 40.h,
                          buttonWidth: 160.w,
                          ButtonTextColor:
                          _isCheck ? Colors.white : Colors.black,
                          buttonBorder: Border.all(
                            width: 1.w,
                            color: _isCheck ? Colors.transparent : Colors.black,
                          ),
                          buttonColor:
                          _isCheck ? Color(0xffDB3022) : Colors.transparent,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _isCheck = false;
                          });
                        },
                        child: CustomButton(
                          textButton: "Leave feedback",
                          fontSize: 14.sp,
                          buttonHeight: 40.h,
                          buttonWidth: 160.w,
                          ButtonTextColor:
                          _isCheck ? Colors.black : Colors.white,
                          buttonColor:
                          _isCheck ? Colors.transparent : Color(0xffDB3022),
                          buttonBorder: Border.all(
                            width: 1.w,
                            color: _isCheck ? Colors.black : Colors.transparent,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 50.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

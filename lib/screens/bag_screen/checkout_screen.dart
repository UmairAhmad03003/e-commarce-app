
import 'package:e_com_project/screens/bag_screen/payment_screens/payment_card_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/custom_appbar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_container_delivery_brand.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/reuse_text_row.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppbar(appBarText: "Checkout"),
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: "Shipping address",
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 21.h),
                  Container(
                    height: 108.h,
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
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: 18.h,
                        left: 23.w,
                        right: 23.w,
                      ),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: "Jane Doe",
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                              ),
                              SizedBox(height: 7.h),
                              CustomText(
                                text: "3 Newbridge Court",
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                              CustomText(
                                text: "Chino Hills, CA 91709, United States",
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              CustomText(
                                text: "Change",
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                textColors: Color(0xffDB3022),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 56.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: "Payment",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      CustomText(
                        text: "Change",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        textColors: Color(0xffDB3022),
                      ),
                    ],
                  ),
                  SizedBox(height: 17.h),
                  Row(
                    children: [
                      Container(
                        height: 38.h,
                        width: 64.w,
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
                        child: Center(
                          child: Image.asset(
                            "assets/images/master_card.png",
                            height: 25.h,
                            width: 32.w,
                          ),
                        ),
                      ),
                      SizedBox(width: 17.w),
                      CustomText(
                        text: "**** **** **** 3947",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  SizedBox(height: 51.h),
                  CustomText(
                    text: "Delivery method",
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 21.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomContainerDeliveryBrand(
                        brandImage: "assets/images/fedex_brand.png",
                        brandDeliveryTimeAndDate: " 2-3 days",
                      ),
                      CustomContainerDeliveryBrand(
                        brandImage: "assets/images/usps_brand.png",
                        brandDeliveryTimeAndDate: " 2-3 days",
                      ),
                      CustomContainerDeliveryBrand(
                        brandImage: "assets/images/dhl_brand.png",
                        brandDeliveryTimeAndDate: " 2-3 days",
                      ),
                    ],
                  ),
                  SizedBox(height: 52.h),
                  ReuseTextRow(leftSideText: "Order:", rigthSideText: "112\$"),
                  SizedBox(height: 14.h),
                  ReuseTextRow(
                    leftSideText: "Delivery:",
                    rigthSideText: "15\$",
                  ),
                  SizedBox(height: 14.h),
                  ReuseTextRow(
                    leftSideText: "Summary:",
                    rigthSideText: "127\$",
                  ),
                  SizedBox(height: 23.h),
                  CustomButton(
                    textButton: "SUBMIT ORDER",
                    buttonHeight: 48.h,
                    buttonColor: Color(0xffDB3022),
                    ButtonTextColor: Colors.white,
                    buttonWidth: double.infinity,
                    fontSize: 14.sp,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PaymentCardScreen(),
                        ),
                      );
                    },
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 8.r,
                        spreadRadius: 0.r,
                        offset: Offset(0.w, 4.h),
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
  }
}

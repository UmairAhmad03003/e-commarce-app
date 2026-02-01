
import 'package:e_com_project/screens/bag_screen/payment_screens/shipping_address_screens/success_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../widgets/custom_appbar.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/custom_text.dart';
import '../../../../widgets/custom_textfield.dart';

class AddShippingAddress extends StatefulWidget {
  const AddShippingAddress({super.key});

  @override
  State<AddShippingAddress> createState() => _AddShippingAddressState();
}

class _AddShippingAddressState extends State<AddShippingAddress> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppbar(appBarText: "Adding Shipping Address"),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30.h),
                  CustomTextfield(
                    obsecureText: false,
                    hintText: "Full name",
                    hintTextColor: Colors.grey,
                    hintTextPadingVertical: 9.h,
                  ),
                  SizedBox(height: 20.h),
                  CustomTextfield(
                    obsecureText: false,
                    hintText: "Address",
                    hintTextColor: Colors.grey,
                    hintTextPadingVertical: 9.h,
                  ),
                  SizedBox(height: 20.h),
                  CustomTextfield(
                    obsecureText: false,
                    hintText: "City",
                    hintTextColor: Colors.grey,
                    hintTextPadingVertical: 9.h,
                  ),
                  SizedBox(height: 20.h),
                  CustomTextfield(
                    obsecureText: false,
                    hintText: "State/Province/Region",
                    hintTextColor: Colors.grey,
                    hintTextPadingVertical: 9.h,
                  ),
                  SizedBox(height: 20.h),
                  CustomTextfield(
                    obsecureText: false,
                    hintText: "Zip Code (Postal Code)",
                    hintTextColor: Colors.grey,
                    hintTextPadingVertical: 9.h,
                  ),
                  SizedBox(height: 20.h),
                  Container(
                    height: 64.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.r),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade300,
                          blurRadius: 8.r,
                          spreadRadius: 0.r,
                          offset: Offset(0.w, 1.h),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 20.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 14.h),
                              CustomText(
                                text: "Country",
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w400,
                                textColors: Colors.grey,
                              ),

                              CustomText(
                                text: "United States",
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.keyboard_arrow_right),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40.h),
                  CustomButton(
                    textButton: "SAVE ADDRESS",
                    buttonHeight: 48.h,
                    fontSize: 14.sp,
                    buttonColor: Color(0xffDB3022),
                    ButtonTextColor: Colors.white,
                    buttonWidth: double.infinity,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SuccessScreen(),
                        ),
                      );
                    },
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

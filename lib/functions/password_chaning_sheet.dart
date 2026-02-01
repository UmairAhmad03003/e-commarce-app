
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_textfield.dart';

class PasswordChangingSheet extends StatefulWidget {
  const PasswordChangingSheet({super.key});

  @override
  State<PasswordChangingSheet> createState() => _PasswordChangingSheetState();
}

class _PasswordChangingSheetState extends State<PasswordChangingSheet> {
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.5,
      maxChildSize: 0.9,
      minChildSize: 0.5,
      builder: (context, scrollController) {
        return Container(
          height: 500.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(34.r),
              topLeft: Radius.circular(34.r),
            ),
            color: Colors.white,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: SingleChildScrollView(
              controller: scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 14.h),
                  Center(
                    child: Container(
                      height: 6.h,
                      width: 60.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3.r),
                        color: Color(0xff9B9B9B),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h,),
                  CustomText(
                    text: "Password Change",
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 18.h),
                  CustomTextfield(
                    obsecureText: true,
                    hintText: "Old Password",
                    hintTextPadingVertical: 10.h,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: 14.h),
                  Align(
                    alignment: Alignment.topRight,
                    child: CustomText(
                      text: "Forgot Password?",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      textColors: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 18.h),
                  CustomTextfield(
                    obsecureText: true,
                    hintText: "New Password",
                    hintTextPadingVertical: 10.h,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: 24.h),
                  CustomTextfield(
                    obsecureText: true,
                    hintText: "Repeat New Password",
                    hintTextPadingVertical: 10.h,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: 32.h),
                  CustomButton(
                    textButton: "SAVE PASSWORD",
                    buttonHeight: 48.h,
                    buttonWidth: double.infinity,
                    fontSize: 14.sp,
                    buttonColor: Color(0xffDB3022),
                    ButtonTextColor: Colors.white,
                  ),
                  SizedBox(height: 30.h,),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/custom_textfield.dart';
import 'login_screen.dart';

class ForgotScreen extends StatefulWidget {
  const ForgotScreen({super.key});

  @override
  State<ForgotScreen> createState() => _ForgotScreenState();
}

class _ForgotScreenState extends State<ForgotScreen> {
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xffF9F9F9),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  child: Icon(Icons.arrow_back_ios_new_outlined, size: 24.sp),
                ),
                SizedBox(height: 30.h),
                CustomText(
                  text: "Forgot Password",
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: 80.h),
                CustomText(
                  text:
                  "Please, enter your email address. You will receive\n"
                      "a link to create a new password via email.",
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 20.h),
                CustomTextfield(
                  hintText: "umairahmad@gmail.com",
                  suffixIcon: Icon(Icons.close, color: Colors.red),
                  lebalEmail: "Email",
                  hintTextColor: Colors.black,
                  controller: emailController,
                  obsecureText: false,
                  hintTextPadingVertical: 9.h,
                ),
                SizedBox(height: 50.h),
                CustomButton(
                  buttonColor: Color(0xffDB3022),
                  fontSize: 14.sp,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 8.r,
                      spreadRadius: 0.r,
                      offset: Offset(0.h, 4.w),
                    ),
                  ],
                  buttonHeight: 48.h,
                  buttonWidth: double.infinity,
                  onTap: () {
                    setState(() {
                      print(emailController.text.toString());
                    });
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  textButton: "SEND",
                  ButtonTextColor: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

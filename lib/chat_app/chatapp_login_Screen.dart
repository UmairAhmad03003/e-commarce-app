import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../screens/auth_screen/forgot_screen.dart';
import '../screens/auth_screen/signup_screen.dart';
import '../screens/buttom_bar/buttom_bar.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_social_media_container.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_textfield.dart';
import 'chatapp_home_screen.dart';

class ChatappLoginScreen extends StatefulWidget {
  const ChatappLoginScreen({super.key});

  @override
  State<ChatappLoginScreen> createState() => _ChatappLoginScreenState();
}

class _ChatappLoginScreenState extends State<ChatappLoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 60.h),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignupScreen()),
                    );
                  },
                  child: Icon(Icons.arrow_back_ios_new_outlined, size: 24.sp),
                ),
                SizedBox(height: 30.h),
                CustomText(
                  text: "ChatApp",
                  fontSize: 34.sp,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: 70.h),
                CustomTextfield(
                  hintText: "Email",
                  hintTextColor: Colors.grey,
                  suffixIcon: Icon(Icons.done, color: Colors.green),
                  controller: emailController,
                  obsecureText: false,
                  hintTextPadingVertical: 9.h,
                ),
                SizedBox(height: 20.h),
                CustomTextfield(
                  hintText: "Password",
                  hintTextColor: Color(0xff9B9B9B),
                  suffixIcon: null,
                  controller: passwordController,
                  obsecureText: true,
                  hintTextPadingVertical: 3.h,
                ),
                SizedBox(height: 50.h),
                CustomButton(
                  buttonColor: Color(0xffDB3022),
                  fontSize: 14.sp,
                  ButtonTextColor: Colors.white,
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
                    // _loginSendData(
                    //   emailController.text,
                    //   passwordController.text,
                    // );
                    _loginUser();
                  },
                  textButton: "LOGIN",
                ),
                SizedBox(height: 80.h),
                Center(
                  child: CustomText(
                    text: "Or sign up with social account",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomSocialMediaContainer(
                      containerIcon: "assets/icons/google_icon.png",
                    ),
                    SizedBox(width: 20.w),
                    CustomSocialMediaContainer(
                      containerIcon: "assets/icons/fb_icon.png",
                    ),
                  ],
                ),
                SizedBox(height: 40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _loginUser() async {
    await FirebaseAuth.instance
        .signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        )
        .then((userData) async {
          emailController.clear();
          passwordController.clear();
          print(userData);
          // es if else  ke zariye email ke verifcation hote he ke ye email verify he ya ni gamil se ....
          if (userData.user!.emailVerified) {
            print("Email is verified");
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => ChatappHomeScreen(),
              ),
                  (route) => false,
            );
          } else {
            print("Please verify your Email");
            await FirebaseAuth.instance.signOut();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Re Try"), backgroundColor: Colors.red),
            );
          }
        });
  }
}

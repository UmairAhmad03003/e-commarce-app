import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_com_project/screens/auth_screen/login_screen.dart';
import 'package:e_com_project/screens/auth_screen/signup_screen.dart';
import 'package:e_com_project/screens/buttom_bar/buttom_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_social_media_container.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/custom_textfield.dart';
import 'forgot_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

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
                      MaterialPageRoute(builder: (context) => SignupScreen()),
                    );
                  },
                  child: Icon(Icons.arrow_back_ios_new_outlined, size: 24.sp),
                ),
                SizedBox(height: 30.h),
                CustomText(
                  text: "Login",
                  fontSize: 34.sp,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: 70.h),
                CustomTextfield(
                  lebalEmail: "Email",
                  hintText: "Email",
                  hintTextColor: Colors.grey,
                  suffixIcon: Icon(Icons.done, color: Colors.green),
                  controller: emailController,
                  obsecureText: false,
                  hintTextPadingVertical: 9.h,
                ),
                SizedBox(height: 20.h),
                CustomTextfield(
                  lebalEmail: "",
                  hintText: "Password",
                  hintTextColor: Color(0xff9B9B9B),
                  suffixIcon: null,
                  controller: passwordController,
                  obsecureText: true,
                  hintTextPadingVertical: 3.h,
                ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CustomText(
                      text: "Forgot your password ?",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(width: 10.w),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ForgotScreen(),
                          ),
                        );
                      },
                      child: Image.asset(
                        "assets/icons/forward_space.png",
                        height: 24.h,
                        width: 24.w,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40.h),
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
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => ButtomNavBar()),
                      (route) => false,
                    );
                  },
                  textButton: "LOGIN",
                ),
                SizedBox(height: 140.h),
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
          } else {
            print("Please verify your Email");
            await FirebaseAuth.instance.signOut();
          }
        });
  }

  Future<void> _loginSendData(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("please re enter"), backgroundColor: Colors.red),
      );
      return;
    }
    try {
      String docId =
          FirebaseFirestore.instance.collection("userLoginData").doc().id;
      await FirebaseFirestore.instance
          .collection("userLoginData")
          .doc(docId)
          .set({
            "email": email,
            "password": password,
            "docId": docId,
          }, SetOptions(merge: true));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Login Sucssfull"),
          backgroundColor: Colors.green,
        ),
      );
    }
    // Use karo jab aap:
    // Firestore use kar rahe ho
    // Firebase Auth (login/signup)
    // Firebase Storage (image upload)
    on FirebaseException catch (e) {
      print("Firebase error ${e.message}");
    }
    //Jab internet connection nahi hota
    on SocketException catch (e) {
      print("Internet Problem $e");
    }
    // Jab native plugin (image picker, camera, Google sign-in) se related issue aaye
    on PlatformException catch (e) {
      print("PlatForm Plugins Error : $e");
    }
    //Jab aap data ko parse karte ho (jaise json.decode) aur format galat ho
    // jab data format issue ho
    on FormatException catch (e) {
      print("Data Format Issue : $e");
    }
    //Jab koi operation zyada time le raha ho (like HTTP request delay)
    on TimeoutException catch (e) {
      print("Request Timeout : $e");
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Failed $e"), backgroundColor: Colors.red),
      );
    }
    emailController.clear();
    passwordController.clear();
  }
}

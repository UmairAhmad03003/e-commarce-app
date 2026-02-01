import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_social_media_container.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/custom_textfield.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Color(0xffF9F9F9),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                Icon(Icons.arrow_back_ios_new_outlined, size: 24.sp),
                SizedBox(height: 30.h),
                CustomText(
                  text: "Sign Up",
                  fontSize: 34.sp,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: 60.h),
                CustomTextfield(
                  lebalEmail: "Name",
                  hintText: "Umair",
                  hintTextColor: Colors.black,
                  suffixIcon: Icon(Icons.done, color: Colors.green),
                  controller: nameController,
                  obsecureText: false,
                  hintTextPadingVertical: 9.h,
                ),
                SizedBox(height: 20.h),
                CustomTextfield(
                  lebalEmail: "Email",
                  hintText: "umairahmad@gmail.com",
                  hintTextColor: Colors.black,
                  suffixIcon: null,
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
                      text: "Already have an account?",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(width: 10.w),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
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
                    // _signUpSendData(
                    //   nameController.text,
                    //   emailController.text,
                    //   passwordController.text,
                    // );
                    _createAccount();
                  },
                  textButton: "SIGN UP",
                  ButtonTextColor: Colors.white,
                ),
                SizedBox(height: 90.h),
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  // es method ke zarye ham user ka data firebase auth me save karte he ....
  _createAccount() async {
    ///use try catch and finally in the start
    await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        )
        .then((value) async {
          // es line ke zariye email ko verify kiya jata he gmail ke zarye se ....
          await FirebaseAuth.instance.currentUser!.sendEmailVerification();
          ///Here to send to send user email, uuid, Name, Created at
          _signUpDataSend(
            emailController.text,
            nameController.text,
            value.user!.uid,
          );
          nameController.clear();
          emailController.clear();
          passwordController.clear();
          print("calleeeeeeeed");
          print(value.user!.uid);
        })
        .whenComplete(() {
          print("process complete");
        });
  }

  // es method ke zarye ham user ka data firebasefirestore me save karenge ....
  _signUpDataSend(String email, String name, String uid) {
    try {
      if (email.isEmpty || name.isEmpty || uid.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Please re enter"),
            backgroundColor: Colors.deepOrange,
          ),
        );
        return;
      }

      FirebaseFirestore.instance.collection("userSignUpSendData").doc(uid).set({
        "email": email,
        "name": name,
        "uid": uid,
        "SignUpTime": Timestamp.now(),
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Saved Data"), backgroundColor: Colors.green),
      );
    } catch (e) {
      print("errrrrrrrrrrrrrrrrrrrrrrrrrror $e");
    } finally {
      print("run procees sucsefull");
    }
  }
}

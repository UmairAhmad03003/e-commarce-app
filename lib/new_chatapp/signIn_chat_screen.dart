import 'package:e_com_project/new_chatapp/recent_chatlist_screen.dart';
import 'package:e_com_project/new_chatapp/signup_chat_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_textfield.dart';

class SignInChatScreen extends StatefulWidget {
  const SignInChatScreen({super.key});

  @override
  State<SignInChatScreen> createState() => _SignInChatScreenState();
}

class _SignInChatScreenState extends State<SignInChatScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 60.h),
              Align(
                alignment: Alignment.center,
                child: CustomText(
                  text: "Login Screen",
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w700,
                  textColors: Colors.blue,
                ),
              ),
              SizedBox(height: 150.h),
              CustomTextfield(
                obsecureText: false,
                hintText: "Email",
                controller: emailController,
                hintTextColor: Colors.blue,
                suffixIcon: Icon(Icons.email, color: Colors.blue),
              ),
              SizedBox(height: 20),
              CustomTextfield(
                obsecureText: false,
                hintText: "Password",
                controller: passwordController,
                hintTextColor: Colors.blue,
                suffixIcon: Icon(Icons.password, color: Colors.blue),
              ),
              SizedBox(height: 70.h),
              CustomButton(
                textButton: "Sign In",
                buttonColor: Colors.blue.shade100,
                ButtonTextColor: Colors.blue,
                buttonHeight: 60.h,
                onTap: () {
                  signInUser();
                },
                fontSize: 20.sp,
              ),
              SizedBox(height: 30.h),
              CustomButton(
                textButton: "Sign Up",
                buttonColor: Colors.blue.shade100,
                ButtonTextColor: Colors.blue,
                buttonHeight: 60.h,
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => SignUpChatScreen()),
                    (route) => false,
                  );
                },
                fontSize: 20.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }

  signInUser() async {
    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          )
          .then((currentUser) async {
            emailController.clear();
            passwordController.clear();
            if (currentUser.user!.emailVerified) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Your Email is Verified"),
                  backgroundColor: Colors.green,
                ),
              );
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => RecentChatListScreen()),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("your email is not verified"),
                  backgroundColor: Colors.red,
                ),
              );
              await FirebaseAuth.instance.signOut();
            }
          });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("error = $e"), backgroundColor: Colors.red),
      );
    } finally {
      print("done");
    }
  }
}

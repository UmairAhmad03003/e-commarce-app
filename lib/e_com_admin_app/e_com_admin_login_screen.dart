import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_textfield.dart';
import 'e_Com_admin_buttom_bar.dart';
import 'home_screen/e_Com_admin_home_Screen.dart';

class EComAdminLoginScreen extends StatefulWidget {
  const EComAdminLoginScreen({super.key});

  @override
  State<EComAdminLoginScreen> createState() => _EComAdminLoginScreenState();
}

class _EComAdminLoginScreenState extends State<EComAdminLoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 120.h),
              CustomText(
                text: "Sign In",
                fontSize: 34.sp,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: 120.h),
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
                lebalEmail: "Password",
                hintText: "Password",
                hintTextColor: Color(0xff9B9B9B),
                suffixIcon: null,
                controller: passwordController,
                obsecureText: true,
                hintTextPadingVertical: 3.h,
              ),
              SizedBox(height: 20.h),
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
                 _loginAdmin();
                },
                textButton: "LOGIN",
              ),
            ],
          ),
        ),
      ),
    );
  }

  _loginAdmin() async {
    FirebaseAuth.instance
        .signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        )
        .then((value) async {
          if (value.user!.uid == "sfS8JVqJrHhlROnNXEQAQfkDOf62") {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => EComAdminButtomBar()),
              (Route<dynamic> route) => false,
            );
          } else {
            await FirebaseAuth.instance.signOut();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("You are not an admin Kindly reenter admin cre"),
              ),
            );
          }
        });
  }
}

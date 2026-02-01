import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:e_com_project/new_chatapp/signIn_chat_screen.dart';
import 'package:e_com_project/widgets/custom_button.dart';
import 'package:e_com_project/widgets/custom_text.dart';
import 'package:e_com_project/widgets/custom_textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import '../screens/auth_screen/login_screen.dart';

class SignUpChatScreen extends StatefulWidget {
  const SignUpChatScreen({super.key});

  @override
  State<SignUpChatScreen> createState() => _SignUpChatScreenState();
}

class _SignUpChatScreenState extends State<SignUpChatScreen> {
  final ImagePicker _imagePicker = ImagePicker();
  File? profileImage;

  Future<void> getProfileImageFromGallery() async {
    final XFile? pickedImage = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      setState(() {
        profileImage = File(pickedImage.path);
      });
    }
  }

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 60.h),
              Align(
                alignment: Alignment.center,
                child: CustomText(
                  text: "SignUp Screen",
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w700,
                  textColors: Colors.blue,
                ),
              ),
              SizedBox(height: 30.h),
              Align(
                alignment: Alignment.center,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 100.h,
                      width: 100.w,
                      decoration: BoxDecoration(
                        color: Colors.blue.shade300,
                        shape: BoxShape.circle,
                      ),
                      child: CircleAvatar(
                        backgroundImage:
                            profileImage != null
                                ? FileImage(profileImage!)
                                : null,
                      ),
                    ),
                    Positioned(
                      bottom: 10.h,
                      right: 0.w,
                      child: InkWell(
                        onTap: () {
                          getProfileImageFromGallery();
                        },
                        child: Icon(Icons.camera_alt, color: Colors.black87),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30.h),
              CustomTextfield(
                obsecureText: false,
                hintText: "Name",
                controller: nameController,
                hintTextColor: Colors.blue,
                suffixIcon: Icon(
                  Icons.drive_file_rename_outline,
                  color: Colors.blue,
                ),
              ),
              SizedBox(height: 20),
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
              SizedBox(height: 20),
              CustomTextfield(
                obsecureText: false,
                hintText: "Phone Number",
                controller: phoneNumberController,
                hintTextColor: Colors.blue,
                suffixIcon: Icon(Icons.phone, color: Colors.blue),
              ),
              SizedBox(height: 50.h),
              CustomButton(
                textButton: "Sign Un",
                buttonColor: Colors.blue.shade100,
                ButtonTextColor: Colors.blue,
                buttonHeight: 60.h,
                onTap: () {
                  createAccountMethod();
                },
                fontSize: 20.sp,
              ),
              SizedBox(height: 20.h),
              CustomButton(
                textButton: "Sign In",
                buttonColor: Colors.blue.shade100,
                ButtonTextColor: Colors.blue,
                buttonHeight: 60.h,
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => SignInChatScreen()),
                    (route) => false,
                  );
                },
                fontSize: 20.sp,
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  /// create account method...

  createAccountMethod() async {
    try {
      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          )
          .then((currentUser) async {
            await FirebaseAuth.instance.currentUser!.sendEmailVerification();

            String imageUrl = "";
            if (profileImage != null) {
              imageUrl = await uploadImageToImgBB(profileImage!.path);
            }

            await sendCurrentUserData(
              nameController.text.trim(),
              emailController.text.trim(),
              passwordController.text.trim(),
              phoneNumberController.text.trim(),
              imageUrl,
            );
          });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("eror = $e}"), backgroundColor: Colors.red),
      );
    } finally {
      print("signup is Complete");
    }
  }

  /// send data to firebase...

  sendCurrentUserData(
    String name,
    String email,
    String password,
    String phoneNumber,
    String imageUrl,
  ) async {
    try {
      String docId =
          FirebaseAuth.instance.currentUser!.uid;

      await FirebaseFirestore.instance
          .collection("chatAppUsers")
          .doc(docId)
          .set({
            "name": name,
            "email": email,
            "password": password,
            "phoneNumber": phoneNumber,
            "profileImage": imageUrl,
            "docId": docId,
          });
      nameController.clear();
      emailController.clear();
      passwordController.clear();
      phoneNumberController.clear();
    } catch (e) {
      print("erorr = $e");
    } finally {
      print("send data method is done");
    }
  }

  /// image upload in imgBB ..
  Future<String> uploadImageToImgBB(String imagePath) async {
    var data = FormData.fromMap({
      "image": await MultipartFile.fromFile(
        imagePath,
        filename: imagePath.split("/").last,
      ),
    });

    var dio = Dio();
    var response = await dio.request(
      "https://api.imgbb.com/1/upload?expiration=600&key=b169d210023847ad0bf9cc70d6f52b74",
      options: Options(
        method: "POST",
        validateStatus: (_) => true,
        sendTimeout: Duration(minutes: 2),
      ),
      data: data,
    );

    print("response code = ${response.statusCode}");
    print("image url ${response.data["data"]["url"]}");

    if (response.statusCode == 200) {
      var imageUrl = response.data["data"]["url"];
      print("image url done =$imageUrl ");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Image Succsfull Upload"),
          backgroundColor: Colors.green,
        ),
      );
      return imageUrl;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("error = ${response.statusCode}"),
          backgroundColor: Colors.red,
        ),
      );
      return "";
    }
  }
}

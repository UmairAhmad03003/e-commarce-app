import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_com_project/screens/auth_screen/image_upload_with_email_id/signin_account.dart';
import 'package:e_com_project/services/upload_image_file.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class SignUpAccount extends StatefulWidget {
  const SignUpAccount({super.key});

  @override
  State<SignUpAccount> createState() => _SignUpAccountState();
}

class _SignUpAccountState extends State<SignUpAccount> {
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final ImagePicker _imagePicker = ImagePicker();
  File? image;

  Future _getImage(ImageSource source) async {
    final XFile? pickedImage = await _imagePicker.pickImage(source: source);
    if (pickedImage != null) {
      setState(() {
        image = File(pickedImage.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 80),
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignInAccount()),
                    );
                  },
                  icon: Icon(Icons.arrow_back),
                ),
                SizedBox(height: 30),
                Center(
                  child: Text(
                    "User SigUp Account Screen",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 30),
                InkWell(
                  onTap: () {
                    _getImage(ImageSource.camera);
                  },
                  child: Center(
                    child: CircleAvatar(
                      backgroundColor: Colors.green,
                      radius: 50,
                      backgroundImage: image != null ? FileImage(image!) : null,
                    ),
                  ),
                  // child: Container(
                  //   height: 200,
                  //   width: double.infinity,
                  //   color: Colors.green,
                  //   child: Center(
                  //     child:
                  //         image != null
                  //             ? Image.file(image!, fit: BoxFit.cover)
                  //             : Text("Tap to Image"),
                  //   ),
                  // ),
                ),
                SizedBox(height: 50),
                Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                  ),
                  child: Center(
                    child: TextFormField(
                      controller: phoneController,
                      validator: (newValue) {
                        if (newValue == null || newValue.isEmpty) {
                          return "please enter phone number";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "phone",
                        border: OutlineInputBorder(borderSide: BorderSide.none),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                        suffixIcon: Icon(Icons.call),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                  ),
                  child: Center(
                    child: TextFormField(
                      controller: emailController,
                      validator: (newValue) {
                        if (newValue == null || newValue.isEmpty) {
                          return "please enter email";
                        } else if (!newValue.contains("@")) {
                          return " please enter correct email";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "Email",
                        border: OutlineInputBorder(borderSide: BorderSide.none),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                        suffixIcon: Icon(Icons.email_outlined),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                  ),
                  child: Center(
                    child: TextFormField(
                      controller: passwordController,
                      validator: (newValue) {
                        if (newValue == null || newValue.isEmpty) {
                          return "please enter password";
                        } else if (newValue.length < 6) {
                          return "please enter at least 6 chractars";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "password",
                        border: OutlineInputBorder(borderSide: BorderSide.none),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                        suffixIcon: Icon(Icons.password),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 50),
                InkWell(
                  onTap: () async {
                    if (_formKey.currentState!.validate()) {
                      if (image == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("please select image"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                      try {
                        String imageUrl = await UploadImage()
                            .uploadImageToImgbb(image!.path);
                        await createUserAccount(imageUrl);
                      } catch (e) {
                        print("erorrrrrrrr signUp $e");
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("erorr signup issue"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                  child: Container(
                    height: 60,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.blue,
                    ),
                    child: Center(child: Text("Click")),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  createUserAccount(String imageUrl) async {
    try {
      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          )
          .then((userCreateAccountData) async {
            await FirebaseAuth.instance.currentUser!.sendEmailVerification();
            _addUserDataInFireBase(
              phoneController.text,
              emailController.text,
              passwordController.text,
              userCreateAccountData.user!.uid,
              imageUrl,
            );
            setState(() {
              phoneController.clear();
              emailController.clear();
              passwordController.clear();
              image = null;
            });
          })
          .whenComplete(() {
            print("account created");
          });
    } catch (e) {
      print("account errrrrrrrrrrrrrrrrrrrrrrrrrrrror $e");
    } finally {
      print("sucsssfullllllllllllllllllllllllllllllll");
    }
  }

  _addUserDataInFireBase(
    String phone,
    String email,
    String password,
    String uid,
    String imageUrl,
  ) async {
    try {
      if (phone.isEmpty ||
          email.isEmpty ||
          password.isEmpty ||
          imageUrl.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Please Fill Your Form"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      await FirebaseFirestore.instance.collection("userSaveData").doc().set({
        "phone": phone,
        "email": email,
        "password": password,
        "uid": uid,
        "imageUrl": imageUrl,
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Your Data Will be Saved"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      print("errrrrrrrrrrrrrrrrrrrrrrrrrrrrr $e");
    } finally {
      print("sucssfull");
    }
  }
}

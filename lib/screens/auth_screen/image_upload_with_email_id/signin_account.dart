import 'package:e_com_project/screens/auth_screen/image_upload_with_email_id/signup_account.dart';
import 'package:e_com_project/screens/auth_screen/image_upload_with_email_id/user_show_data_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignInAccount extends StatefulWidget {
  const SignInAccount({super.key});

  @override
  State<SignInAccount> createState() => _SignInAccountState();
}

class _SignInAccountState extends State<SignInAccount> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 80),
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignUpAccount()),
                    );
                  },
                  icon: Icon(Icons.arrow_back),
                ),
                SizedBox(height: 30),
                Center(
                  child: Text(
                    "User Sign In Account Screen",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 200),
                Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: TextFormField(
                      controller: emailController,
                      validator: (newValue) {
                        if (newValue == null || newValue.isEmpty) {
                          return "Please enter Email";
                        } else if (!newValue.contains("@")) {
                          return "Please enter Correct email";
                        }
                        ;
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "Email",
                        border: OutlineInputBorder(borderSide: BorderSide.none),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.email_outlined),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: TextFormField(
                      controller: passwordController,
                      validator: (newValue) {
                        if (newValue == null || newValue.isEmpty) {
                          return "Please enter Password";
                        }
                        ;
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "Password",
                        border: OutlineInputBorder(borderSide: BorderSide.none),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.password),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 50),
                InkWell(
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      userSignInAccount();
                    }
                  },
                  child: Container(
                    height: 60,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.amber,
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

  userSignInAccount() async {
    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          )
          .then((userLoginAccountData) async {
            if (userLoginAccountData.user!.emailVerified) {
              print("email verifyed");
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => UserShowDataScreen()),
              );
            } else {
              print("please re enter your correct id");
              await FirebaseAuth.instance.signOut();
            }
          });
      emailController.clear();
      passwordController.clear();
    } catch (e) {
      print("erorrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr $e");
    } finally {
      print("sucssfullllyyyyyyyyyyyyyyyy");
    }
  }
}

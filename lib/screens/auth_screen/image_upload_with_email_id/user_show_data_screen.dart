import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UserShowDataScreen extends StatefulWidget {
  const UserShowDataScreen({super.key});

  @override
  State<UserShowDataScreen> createState() => _UserShowDataScreenState();
}

class _UserShowDataScreenState extends State<UserShowDataScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50),
            Center(
              child: Text(
                "User Data Show Screen",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              height: 500,
              width: double.infinity,
              color: Colors.amber,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white,
                      child:
                          imageUrl.isNotEmpty
                              ? Image.network(
                                imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Icon(Icons.person, color: Colors.red);
                                },
                              )
                              : Icon(Icons.person),
                    ),
                    // Container(
                    //   height: 100,
                    //   width: 100,
                    //   decoration: BoxDecoration(
                    //     color: Colors.white,
                    //     shape: BoxShape.circle,
                    //   ),
                    //   child: Center(
                    //     child:
                    //         imageUrl.isNotEmpty
                    //             ? Image.network(
                    //               imageUrl,
                    //             )
                    //             : Icon(
                    //               Icons.person,
                    //               size: 40,
                    //               color: Colors.grey,
                    //             ),
                    //   ),
                    // ),
                    SizedBox(height: 100),
                    Text(userEmail),
                    Text(userPhone),
                    Text(userPassword),
                    Text(userUId),
                  ],
                ),
              ),
            ),
            SizedBox(height: 60),
            InkWell(
              onTap: () {
                _fetchingSingleUserData();
              },
              child: Container(
                height: 60,
                width: double.infinity,
                color: Colors.blue,
                child: Center(child: Text("Click")),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String userEmail = "";
  String userPassword = "";
  String userPhone = "";
  String userUId = "";
  String imageUrl = "";

  _fetchingSingleUserData() async {
    try {
      await FirebaseFirestore.instance
          .collection("userSaveData")
          .doc("RDaYnLAIjx8uPUAt74A1")
          .snapshots()
          .listen((DocumentSnapshot snapShot) {
            setState(() {
              userEmail = snapShot["email"] ?? "";
              userPassword = snapShot["password"] ?? "";
              userPhone = snapShot["phone"] ?? "";
              userUId = snapShot["uid"] ?? "";
              imageUrl = snapShot["imageUrl"] ?? "";
            });
          });
    } catch (e) {
      print("Errrrrrrrrrrrrrror $e");
    } finally {
      print("work sucssfull");
    }
  }
}

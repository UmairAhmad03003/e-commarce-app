import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_com_project/chat_app/user_chat_inbox_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'chatapp_login_Screen.dart';
import 'contect_list_screen.dart';

class ChatappHomeScreen extends StatefulWidget {
  const ChatappHomeScreen({super.key});

  @override
  State<ChatappHomeScreen> createState() => _ChatappHomeScreenState();
}

class _ChatappHomeScreenState extends State<ChatappHomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getAllUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushAndRemoveUntil(context,
              MaterialPageRoute(builder: (context) => ContectListScreen()),
              (route)=>false);
        },
        child: Center(child: Icon(Icons.add)),
      ),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        toolbarHeight: 100,
        title: Text("Chat App"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => ChatappLoginScreen()),
                    (route) => false,
              );
            },
            icon: Icon(Icons.login),
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 20),
              Container(
                height: 60,
                width: double.infinity,
                color: Colors.green.shade100,
                child: Center(
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: "search",
                      prefixIcon: Icon(Icons.search),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: listUsers.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) =>
                                UserChatInboxScreen(
                                  receiverID: listUsers[index].id,
                                  receiverName: listUsers[index]["name"],
                                ),
                          ),
                              (route) => false,
                        );
                      },
                      child: Container(
                        height: 100,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(width: 20),
                            CircleAvatar(
                              backgroundImage: AssetImage(
                                "assets/images/profile_dp.png",
                              ),
                              maxRadius: 30,
                            ),
                            SizedBox(width: 20.w),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [Text(listUsers[index]["name"])],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // List<DocumentSnapshot> allUsers = [];
  //
  // _getAllUsers() async {
  //   FirebaseFirestore.instance
  //       .collection("userSignUpSendData")
  //       .where("uid", isNotEqualTo: FirebaseAuth.instance.currentUser!.uid)
  //       .snapshots()
  //       .listen((QuerySnapshot snapShot) {
  //         snapShot.docs.forEach((e) {
  //           allUsers.clear();
  //           allUsers.add(e);
  //           setState(() {});
  //         });
  //       });
  // }

  List<DocumentSnapshot> listUsers = [];
  String Uid = FirebaseAuth.instance.currentUser!.uid;

  _getAllUsers() async {
    await FirebaseFirestore.instance
        .collection("messages")
        .doc(Uid)
        .collection("chats")
        .snapshots()
        .listen((QuerySnapshot snapShot) {
      listUsers.clear();
      snapShot.docs.forEach((e) {
        listUsers.add(e);
        setState(() {});
      });
    });
  }
}

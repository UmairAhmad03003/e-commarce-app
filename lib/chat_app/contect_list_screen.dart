import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_com_project/chat_app/user_chat_inbox_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContectListScreen extends StatefulWidget {
  const ContectListScreen({super.key});

  @override
  State<ContectListScreen> createState() => _ContectListScreenState();
}

class _ContectListScreenState extends State<ContectListScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getAllUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: allUsers.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => UserChatInboxScreen(
                                receiverID: allUsers[index].id,
                                receiverName: allUsers[index]["name"],
                              ),
                        ),
                        (route) => false,
                      );
                    },
                    child: Container(
                      height: 100.h,
                      width: double.infinity,
                      color: Colors.green,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Center(child: Text(allUsers[index]["name"])),
                            ],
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
    );
  }

  List<DocumentSnapshot> allUsers = [];

  Future<void> _getAllUsers() async {
    await FirebaseFirestore.instance
        .collection("userSignUpSendData")
        .snapshots()
        .listen((QuerySnapshot snapShot) {
          allUsers.clear();
          snapShot.docs.forEach((e) {
            allUsers.add(e);
            setState(() {});
          });
        });
  }
}

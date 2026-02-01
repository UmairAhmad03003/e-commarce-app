import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_com_project/new_chatapp/recent_chatlist_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_textfield.dart';
import 'inbox_screen.dart';

class ContactsListScreen extends StatefulWidget {
  const ContactsListScreen({super.key});

  @override
  State<ContactsListScreen> createState() => _ContactsListScreenState();
}

class _ContactsListScreenState extends State<ContactsListScreen> {
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    getUserData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        toolbarHeight: 60.h,
        centerTitle: true,
        title: CustomText(
          text: "Contacts Screen",
          fontSize: 20.sp,
          fontWeight: FontWeight.w700,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => RecentChatListScreen()),
              (route) => false,
            );
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30.h),
              ListView.builder(
                itemCount: userData.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: InkWell(
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => SenderInboxScreen(
                                  receiverName: userData[index]["name"],
                                  receiverProfileImage:
                                      userData[index]["profileImage"],
                                  receiverUid: userData[index].id,
                                ),
                          ),
                          (route) => false,
                        );
                      },
                      child: Container(
                        height: 200.h,
                        width: double.infinity,
                        decoration: BoxDecoration(color: Colors.blue.shade100),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 10.h,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                maxRadius: 30.r,
                                child: ClipOval(
                                  child: CachedNetworkImage(
                                    imageUrl: userData[index]["profileImage"],
                                    fit: BoxFit.cover,
                                    errorWidget: (context, url, error) {
                                      return Icon(Icons.error);
                                    },
                                    placeholder: (context, url) {
                                      return CircularProgressIndicator();
                                    },
                                  ),
                                ),
                              ),
                              SizedBox(height: 10.h),
                              CustomText(
                                text: userData[index]["name"],
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w500,
                              ),
                              CustomText(
                                text: userData[index]["email"],
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w500,
                              ),
                              CustomText(
                                text: userData[index]["phoneNumber"],
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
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

  List<DocumentSnapshot> userData = [];

  getUserData() async {
    try {
      FirebaseFirestore.instance
          .collection("chatAppUsers")
          .where("docId", isNotEqualTo: FirebaseAuth.instance.currentUser!.uid)
          .snapshots()
          .listen((QuerySnapshot snapShot) {
            userData.clear();
            snapShot.docs.forEach((e) {
              userData.add(e);
              setState(() {});
            });
          });
    } catch (e) {
      print("erorrrrr = $e");
    }
  }
}

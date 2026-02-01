import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_com_project/widgets/custom_textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_text.dart';
import 'contacts_list_screen.dart';
import 'inbox_screen.dart';

class RecentChatListScreen extends StatefulWidget {
  const RecentChatListScreen({super.key});

  @override
  State<RecentChatListScreen> createState() => _RecentChatListScreenState();
}

class _RecentChatListScreenState extends State<RecentChatListScreen> {
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getRecentChatList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        toolbarHeight: 60.h,
        centerTitle: true,
        title: CustomText(
          text: "Chat Screen",
          fontSize: 20.sp,
          fontWeight: FontWeight.w700,
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => ContactsListScreen()),
            (route) => false,
          );
        },
        child: Icon(Icons.contact_page),
      ),

      backgroundColor: Colors.blue.shade50,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              CustomTextfield(
                obsecureText: false,
                hintText: "Search",
                hintTextColor: Colors.blue,
                controller: searchController,
                suffixIcon: Icon(Icons.search, color: Colors.blue),
              ),
              SizedBox(height: 30.h),
              ListView.builder(
                itemCount: recentChatList.length,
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
                                  receiverName:
                                      recentChatList[index]["receiverName"],
                                  receiverProfileImage:
                                      recentChatList[index]["receiverProfileImage"],
                                  receiverUid: recentChatList[index].id,
                                ),
                          ),
                          (route) => false,
                        );
                      },
                      child: Container(
                        height: 100.h,
                        width: double.infinity,
                        decoration: BoxDecoration(color: Colors.blue.shade100),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          child: Row(
                            children: [
                              CircleAvatar(
                                maxRadius: 30.r,
                                child: ClipOval(
                                  child: CachedNetworkImage(
                                    imageUrl:
                                        recentChatList[index]["receiverProfileImage"],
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
                              SizedBox(width: 10.w),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: recentChatList[index]["receiverName"],
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  CustomText(
                                    text: recentChatList[index]["lastMessage"],
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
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

  List<DocumentSnapshot> recentChatList = [];

  Future<void> getRecentChatList() async {
    await FirebaseFirestore.instance
        .collection("chatAppUsers")
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection("chats")
        .snapshots()
        .listen((QuerySnapshot snapShot) {
          recentChatList.clear();
          snapShot.docs.forEach((e) {
            recentChatList.add(e);
            setState(() {});
          });
        });
  }
}

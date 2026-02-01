import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_com_project/new_chatapp/recent_chatlist_screen.dart';
import 'package:e_com_project/widgets/custom_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SenderInboxScreen extends StatefulWidget {
  String? receiverProfileImage;
  String? receiverName;
  String? receiverUid;

  SenderInboxScreen({
    super.key,
    required this.receiverName,
    required this.receiverProfileImage,
    required this.receiverUid,
  });

  @override
  State<SenderInboxScreen> createState() => _SenderInboxScreenState();
}

class _SenderInboxScreenState extends State<SenderInboxScreen> {
  TextEditingController sendMessageController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getMessages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90.h,
        backgroundColor: Colors.blue,
        title: Row(
          children: [
            InkWell(
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RecentChatListScreen(),
                  ),
                  (route) => false,
                );
              },
              child: Icon(Icons.arrow_back_ios_new_rounded),
            ),
            SizedBox(width: 10.w),
            Container(
              height: 50.h,
              width: 50.w,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: CircleAvatar(
                  maxRadius: 30.r,
                  backgroundColor: Colors.white,
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: widget.receiverProfileImage ?? "",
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
              ),
            ),
            SizedBox(width: 10.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: widget.receiverName,
                  fontWeight: FontWeight.w500,
                  fontSize: 17.sp,
                ),
                Row(
                  children: [
                    CustomText(
                      text: "Active Now",
                      fontWeight: FontWeight.w500,
                      fontSize: 12.sp,
                    ),
                    SizedBox(width: 10.w),
                    Container(
                      height: 10.h,
                      width: 10.w,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Spacer(),
            Icon(Icons.call),
            SizedBox(width: 20.w),
            Icon(Icons.video_camera_front_rounded),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 80.h,
        decoration: BoxDecoration(color: Colors.blue.shade50),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(Icons.folder_copy_outlined),
              SizedBox(width: 20.w),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 44.h,
                    width: 200.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(13.r),
                    ),
                    child: Center(
                      child: TextFormField(
                        controller: sendMessageController,
                        decoration: InputDecoration(
                          hintText: "Write your message",
                          suffixIcon: IconButton(
                            onPressed: () {
                              _chatMethod();
                            },
                            icon: Icon(Icons.send, color: Colors.blue),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 10.w),
              Icon(Icons.mic_none),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListView.builder(
              itemCount: senderAllMessages.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 50.h,
                    horizontal: 20.w,
                  ),
                  child: SizedBox(
                    height: 90.h,
                    width: double.infinity,
                    child: Center(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment:
                                senderAllMessages[index]["senderId"] ==
                                        FirebaseAuth.instance.currentUser!.uid
                                    ? Alignment.topRight
                                    : Alignment.topLeft,
                            child: Row(
                              children: [
                                CircleAvatar(
                                  maxRadius: 25.r,
                                  child: ClipOval(
                                    child: CachedNetworkImage(
                                      imageUrl:
                                          widget.receiverProfileImage ?? "",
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
                                CustomText(
                                  text: widget.receiverName,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 17.sp,
                                ),
                              ],
                            ),
                          ),
                          Center(
                            child: Container(
                              height: 40.h,
                              width: 200.w,
                              color: Colors.grey.shade300,
                              child: Align(
                                alignment:
                                    senderAllMessages[index]["senderId"] ==
                                            FirebaseAuth
                                                .instance
                                                .currentUser!
                                                .uid
                                        ? Alignment.topRight
                                        : Alignment.topLeft,
                                child: Text(
                                  senderAllMessages[index]["message"],
                                ),
                              ),
                            ),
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

  String myUid = FirebaseAuth.instance.currentUser!.uid;
  final firebase = FirebaseFirestore.instance;

  List<DocumentSnapshot> senderAllMessages = [];

  _getMessages() async {
    await firebase
        .collection("chatAppUsers")
        .doc(myUid)
        .collection("chats")
        .doc(widget.receiverUid)
        .collection("messages")
        .snapshots()
        .listen((QuerySnapshot snapShot) {
          senderAllMessages.clear();
          snapShot.docs.forEach((e) {
            senderAllMessages.add(e);
            setState(() {});
          });
        });
  }

  _chatMethod() async {
    /// sender chat list method ...
    await firebase
        .collection("chatAppUsers")
        .doc(myUid)
        .collection("chats")
        .doc(widget.receiverUid)
        .set({
          "senderId": myUid,
          "receiverId": widget.receiverUid,
          "receiverName": widget.receiverName,
          "receiverProfileImage": widget.receiverProfileImage,
          "lastMessage": sendMessageController.text.trim(),
          "isRead": false,
          "timeStamp": FieldValue.serverTimestamp(),
        });

    /// sender inbox chat method ....

    String senderMessageId = DateTime.now().microsecondsSinceEpoch.toString();
    await firebase
        .collection("chatAppUsers")
        .doc(myUid)
        .collection("chats")
        .doc(widget.receiverUid)
        .collection("messages")
        .doc(senderMessageId)
        .set({
          "senderId": myUid,
          "receiverId": widget.receiverUid,
          "receiverName": widget.receiverName,
          "userProfileImage": widget.receiverProfileImage,
          "message": sendMessageController.text.trim(),
          "messagesId": senderMessageId,
          "timeStamp": FieldValue.serverTimestamp(),
        });

    /// receiver chat List method ...

    await firebase
        .collection("chatAppUsers")
        .doc(widget.receiverUid)
        .collection("chats")
        .doc(myUid)
        .set({
          "senderId": myUid,
          "receiverId": widget.receiverUid,
          "receiverName": widget.receiverName,
          "receiverProfileImage": widget.receiverProfileImage,
          "lastMessage": sendMessageController.text.trim(),
          "isRead": false,
          "timeStamp": FieldValue.serverTimestamp(),
        });

    /// receiver inbox chat method ...
    String receiverMessageId = DateTime.now().microsecondsSinceEpoch.toString();
    await firebase
        .collection("chatAppUsers")
        .doc(widget.receiverUid)
        .collection("chats")
        .doc(myUid)
        .collection("messages")
        .doc(receiverMessageId)
        .set({
          "senderId": myUid,
          "receiverId": widget.receiverUid,
          "receiverName": widget.receiverName,
          "receiverProfileImage": widget.receiverProfileImage,
          "message": sendMessageController.text.trim(),
          "messagesId": receiverMessageId,
          "timeStamp": FieldValue.serverTimestamp(),
        });
    sendMessageController.clear();
  }
}

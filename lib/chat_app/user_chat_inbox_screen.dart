import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_com_project/chat_app/chatapp_home_screen.dart';
import 'package:e_com_project/widgets/custom_textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserChatInboxScreen extends StatefulWidget {
  final String receiverID;
  final String receiverName;

  const UserChatInboxScreen({
    super.key,
    required this.receiverID,
    required this.receiverName,
  });

  @override
  State<UserChatInboxScreen> createState() => _UserChatInboxScreenState();
}

class _UserChatInboxScreenState extends State<UserChatInboxScreen> {
  TextEditingController _message = TextEditingController();
  bool sender = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getChats();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        bottomNavigationBar: Container(
          color: Colors.blue,
          height: 60.h,
          width: double.infinity,
          child: Row(
            children: [
              Container(
                height: 60.h,
                width: 300.w,
                decoration: BoxDecoration(color: Colors.green),
                child: Center(
                  child: TextFormField(
                    controller: _message,
                    decoration: InputDecoration(
                      labelText: "Message",
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              InkWell(
                onTap: () {
                  _sendMessage();
                },
                child: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    shape: BoxShape.circle,
                  ),
                  child: Center(child: Icon(Icons.send)),
                ),
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            Container(
              height: 80.h,
              width: double.infinity,
              color: Colors.green,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatappHomeScreen(),
                          ),
                          (route) => false,
                        );
                      },
                      child: Icon(Icons.arrow_back),
                    ),
                    SizedBox(width: 20),
                    CircleAvatar(
                      backgroundImage: AssetImage(
                        "assets/images/profile_dp.png",
                      ),
                      maxRadius: 20,
                    ),
                    SizedBox(width: 20),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [Text(widget.receiverName), Text("online")],
                    ),
                    Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconButton(onPressed: () {}, icon: Icon(Icons.call)),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.video_call),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: allChats.length,
                itemBuilder: (context, i) {
                  return Align(
                    alignment:
                        allChats[i]["senderID"] ==
                                FirebaseAuth.instance.currentUser!.uid
                            ? Alignment.topRight
                            : Alignment.topLeft,
                    child: Text(allChats[i]["message"]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  final firebase = FirebaseFirestore.instance;
  String myUID = FirebaseAuth.instance.currentUser!.uid;
  List<DocumentSnapshot> allChats = [];

  _getChats() async {
    firebase
        .collection("messages")
        .doc(myUID)
        .collection("chats")
        .doc(widget.receiverID)
        .collection("allMessages")
        .snapshots()
        .listen((QuerySnapshot snapShot) {
          allChats.clear();
          snapShot.docs.forEach((e) {
            allChats.add(e);
            setState(() {});
          });
        });
  }

  _sendMessage() {
    /// ye method ham khod koe liye lek rahe he ke es se user ko hamare sms or inbox show hoge or chat list show hoge osko .
    ///For Chat List
    firebase
        .collection("messages")
        .doc(myUID)
        .collection("chats")
        .doc(widget.receiverID)
        .set({
          "senderID": myUID,
          "receiverID": widget.receiverID,
          "name": widget.receiverName,
          "lastMessage": _message.text,
          "isRead": false,
          "timestamp": FieldValue.serverTimestamp(),
        });

    ///For Send Message
    String docID = DateTime.now().millisecondsSinceEpoch.toString();
    firebase
        .collection("messages")
        .doc(myUID)
        .collection("chats")
        .doc(widget.receiverID)
        .collection("allMessages")
        .doc(docID)
        .set({
          "senderID": myUID,
          "receiverID": widget.receiverID,
          "message": _message.text,
          "timestamp": FieldValue.serverTimestamp(),
          "docID": docID,
        });

    //yaha se jo methods he wo ham dosre user ke liye bana rahe he jes se osko sender ke sms show honge or osko recent chat list be show hoge.
    ///For Chat List
    firebase
        .collection("messages")
        .doc(widget.receiverID)
        .collection("chats")
        .doc(myUID)
        .set({
          "senderID": myUID,
          "receiverID": widget.receiverID,
          "name": widget.receiverName,
          "lastMessage": _message.text,
          "isRead": false,
          "timestamp": FieldValue.serverTimestamp(),
        });

    ///For Send Message
    String docsID = DateTime.now().millisecondsSinceEpoch.toString();
    firebase
        .collection("messages")
        .doc(widget.receiverID)
        .collection("chats")
        .doc(myUID)
        .collection("allMessages")
        .doc(docsID)
        .set({
          "senderID": myUID,
          "receiverID": widget.receiverID,
          "message": _message.text,
          "timestamp": FieldValue.serverTimestamp(),
          "docID": docsID,
        });
    print("message sent");
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UpdateScreen extends StatefulWidget {
  const UpdateScreen({super.key});

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  @override
  void initState() {
    _fetchUserLoginData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 500,
            child: ListView.builder(
              itemCount: userLoginData.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 100,
                    width: 200,
                    color: Colors.amber,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(userLoginData[index]["email"]),
                              Text(userLoginData[index]["password"]),
                              InkWell(
                                onTap: () {
                                  _userLoginDataUpdate(
                                    userLoginData[index]["docId"],
                                  );
                                },
                                child: Icon(
                                  Icons.tips_and_updates,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  _userLoginDataUpdate(String docId) async {
    FirebaseFirestore.instance.collection("userLoginData").doc(docId).update({
      "email": "ahmad khan",
      "password": "6544567",
    });
  }

  List<DocumentSnapshot> userLoginData = [];

  _fetchUserLoginData() async {
    FirebaseFirestore.instance.collection("userLoginData").snapshots().listen((
      QuerySnapshot snapShot,
    ) {
      userLoginData.clear();
      for (var e in snapShot.docs) {
        setState(() {
          userLoginData.add(e);
        });
      }
    });
  }
}

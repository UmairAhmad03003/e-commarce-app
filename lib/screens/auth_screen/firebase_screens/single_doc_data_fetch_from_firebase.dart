import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class SingleDocDataFetchFromFirebase extends StatefulWidget {
  const SingleDocDataFetchFromFirebase({super.key});

  @override
  State<SingleDocDataFetchFromFirebase> createState() =>
      _SingleDocDataFetchFromFirebaseState();
}

class _SingleDocDataFetchFromFirebaseState
    extends State<SingleDocDataFetchFromFirebase> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 100,
            width: 200,
            color: Colors.amber,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(email),
                Text(password),
              ],
            ),
          ),
        SizedBox(height: 40,),
        InkWell(
          onTap: (){
            _fetchSignleDocDataFromFirebase();
          },
          child: Center(
            child: Container(
              height: 50,
              width: 100,
              color: Colors.deepOrangeAccent,
              child: Center(child: Text("Fetch Data")),
            ),
          ),
        ),
        ],
      ),
    );
  }

  String email = "";
  String password = "";

  _fetchSignleDocDataFromFirebase() async {
    await FirebaseFirestore.instance
        .collection("userLoginData")
        .doc("KV3EiuU91nqGEJivXgYC")
        .snapshots()
        .listen((DocumentSnapshot snapShot) {
          print(snapShot.data());
          setState(() {
            email = snapShot["email"];
            password = snapShot["password"];
          });
        });
  }
}

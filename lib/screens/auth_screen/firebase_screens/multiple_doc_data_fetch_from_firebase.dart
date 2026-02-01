import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class MultipleDocDataFetchFromFirebase extends StatefulWidget {
  const MultipleDocDataFetchFromFirebase({super.key});

  @override
  State<MultipleDocDataFetchFromFirebase> createState() =>
      _MultipleDocDataFetchFromFirebaseState();
}

class _MultipleDocDataFetchFromFirebaseState
    extends State<MultipleDocDataFetchFromFirebase> {
  List<DocumentSnapshot> listOfUserLoginData = [];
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
              itemCount: listOfUserLoginData.length,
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
                          Text(listOfUserLoginData[index]["email"]),
                          Text(listOfUserLoginData[index]["password"]),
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

  _fetchUserLoginData() async {
    await FirebaseFirestore.instance
        .collection("userLoginData")
        .snapshots()
        .listen((QuerySnapshot snapShot) {
          for (var e in snapShot.docs) {
            listOfUserLoginData.add(e);
            setState(() {});
          }
        });
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class DeleteScreen extends StatefulWidget {
  const DeleteScreen({super.key});

  @override
  State<DeleteScreen> createState() => _DeleteScreenState();
}

class _DeleteScreenState extends State<DeleteScreen> {

 List<DocumentSnapshot> allDocsData = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 500,
            child: ListView.builder(
              itemCount: allDocsData.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 100,
                    width: 200,
                    color: Colors.amber,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(allDocsData[index]["email"]),
                            Text(allDocsData[index]["password"]),
                            InkWell(onTap: (){
                              _userLoginDataDelete(allDocsData[index]["uid"]);
                            },child: Icon(Icons.delete)),
                          ],
                        ),
                      ],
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

  _userLoginDataDelete(String docId) async {
    FirebaseFirestore.instance.collection("userLoginData").doc(docId).delete();
  }

  @override
  void initState() {
    super.initState();
    _fetchUserLoginData();
  }

  _fetchUserLoginData()async{
    FirebaseFirestore.instance.collection("userLoginData").snapshots().listen((QuerySnapshot snapSot) {
      allDocsData.clear();
      for (var e in snapSot.docs) {
        allDocsData.add(e);
        setState(() {});
      }
    });
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class BackendScreen extends StatefulWidget {
  const BackendScreen({super.key});

  @override
  State<BackendScreen> createState() => _BackendScreenState();
}

class _BackendScreenState extends State<BackendScreen> {
  // es init state ko hamne es liye use kiya he taake function ya method
  // jeske zariye user ka data fitch karna he firebase se
  // ye function pehle run ho jae ui ke run hone se pehle....
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _getSingleData();
        },
      ),

      body: ListView.builder(
        itemCount: allData.length,
        itemBuilder: (context, i) {
          return ListTile(
            title: Text(allData[i]["email"]),
            subtitle: Text(allData[i]["password"]),
            leading: IconButton(
              onPressed: () async {
                await FirebaseFirestore.instance
                    .collection("userLoginData")
                    .doc(allData[i]["uid"])
                    .set({
                      "email": "john.jay@example.com",
                    }, SetOptions(merge: true));
              },
              icon: Icon(Icons.edit),
            ),
            trailing: IconButton(
              onPressed: () {
                // allData.removeAt(i);
                setState(() {});
                // FirebaseFirestore.instance
                //     .collection("userLoginData")
                //     .doc(allData[i]["uid"])
                //     .delete();
              },
              icon: Icon(Icons.delete),
            ),
          );
        },
      ),
      // body: Column(
      //   children: [
      //     ListTile(
      //       title: Text(email),
      //       subtitle: Text(passwrd),
      //       trailing: IconButton(
      //         onPressed: () {
      //           FirebaseFirestore.instance
      //               .collection("userLoginData")
      //               .doc()
      //               .delete();
      //         },
      //         icon: Icon(Icons.delete),
      //       ),
      //     ),
      //   ],
      // ),
    );
  }

  // es empty list me wo data ae ga ma ke form me jo firebase firestore me he doc me .....
  List<DocumentSnapshot> allData = [];

  // data ko firebase se fitch karne ke liye ye fuction or ye method use hota he ...
  _getData() {
    FirebaseFirestore.instance.collection("userLoginData").snapshots().listen((
      QuerySnapshot snapSot,
    ) {
      allData.clear();
      for (var e in snapSot.docs) {
        allData.add(e);
        setState(() {});
      }
    });
  }

  String email = "";
  String passwrd = "";

  _getSingleData() async {
    // var userData = await FirebaseFirestore.instance.collection("userLoginData").doc("9a80j3euIcTA9h3UW3O").get();
    // print(userData.data());

    await FirebaseFirestore.instance
        .collection("userLoginData")
        .doc("9a80j3eufIcTA9h3UW3O")
        .snapshots()
        .listen((DocumentSnapshot snapSot) {
          print(snapSot.data());
          setState(() {
            email = snapSot["email"];
            passwrd = snapSot["password"];
          });
        });
  }
}

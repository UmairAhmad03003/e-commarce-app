import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_com_project/e_com_admin_app/category_screen/update_category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../widgets/custom_text.dart';

class EComWomanCategoryScreen extends StatefulWidget {
  const EComWomanCategoryScreen({super.key});

  @override
  State<EComWomanCategoryScreen> createState() =>
      _EComWomanCategoryScreenState();
}

class _EComWomanCategoryScreenState extends State<EComWomanCategoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ListView.builder(
                itemCount: categoryListContainer.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(top: 16.h),
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: 100.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: Colors.white,
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                deleteFetchCategoryData(
                                  categoryListContainer[index]["docId"],
                                );
                              },
                              icon: Icon(Icons.delete),
                            ),
                            IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) => UpdateCategoryScreen(
                                          currentName:
                                              categoryListContainer[index]["name"],
                                          currentImage:
                                              categoryListContainer[index]["imageUrl"],
                                          docId:
                                              categoryListContainer[index].id,
                                        ),
                                  ),
                                );
                              },
                              icon: Icon(Icons.edit),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 23.w),
                              child: CustomText(
                                text: categoryListContainer[index]["name"] ?? "",
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Spacer(),
                            CachedNetworkImage(
                              imageUrl:
                                  categoryListContainer[index]["imageUrl"] ?? "",
                              height: 100.h,
                              width: 101.w,
                              fit: BoxFit.cover,
                              placeholder: (context, url) {
                                return CircularProgressIndicator();
                              },
                              errorWidget: (context, url, error) {
                                return Icon(Icons.error_outline_outlined);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    _fetchCategoryData();
    super.initState();
  }

  List<DocumentSnapshot> categoryListContainer = [];

  Future<void> _fetchCategoryData() async {
    try {
      await FirebaseFirestore.instance
          .collection("CategoryData")
          .snapshots()
          .listen((QuerySnapshot snapShot) {
            categoryListContainer.clear();
            snapShot.docs.forEach((uploadData) {
              categoryListContainer.add(uploadData);
              setState(() {});
            });
          });
    } on FirebaseException catch (e) {
      print("firebase erorrrrrrrrrr ${e.message}");
      Fluttertoast.showToast(msg: "work is not Done", textColor: Colors.red);
    }
  }

  deleteFetchCategoryData(String docId) async {
    await FirebaseFirestore.instance
        .collection("CategoryData")
        .doc(docId)
        .delete();
  }
}

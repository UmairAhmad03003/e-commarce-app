import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_com_project/e_com_admin_app/add_product_screen/e_Com_Admin_add_product_screen.dart';
import 'package:e_com_project/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../screens/home_screen/product_screen/product_bottom_bar_screen.dart';
import '../../widgets/custom_list_container.dart';
import '../product_card_screen/e_com_admin_card_screen.dart';

class EComAdminHomeScreen extends StatefulWidget {
  const EComAdminHomeScreen({super.key});

  @override
  State<EComAdminHomeScreen> createState() => _EComAdminHomeScreenState();
}

class _EComAdminHomeScreenState extends State<EComAdminHomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EComAdminAddProductScreen(
              ),
            ),
          );
        },
        backgroundColor: Colors.red,
        child: Center(child: Icon(Icons.add)),
      ),
      backgroundColor: Colors.white,
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 60.h),
                CustomText(
                  text: "All Product",
                  fontSize: 34.sp,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: "Sale",
                          fontSize: 34.sp,
                          fontWeight: FontWeight.bold,
                        ),
                        CustomText(
                          text: "Super summer sale",
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                          textColors: Colors.grey,
                        ),
                      ],
                    ),
                    CustomText(
                      text: "View all",
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                SizedBox(
                  height: 300.h,
                  width: double.infinity,
                  child: ListView.builder(
                    clipBehavior: Clip.none,
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemCount: allProducts.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CustomListContainer(
                          imageOnTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => EComAdminCardScreen(
                                      product: allProducts[index],
                                    ),
                              ),
                            );
                          },
                          listImage: allProducts[index]["images"][0],
                          oldPrice: "12",
                          newPrice: allProducts[index]["price"],
                          itemName: allProducts[index]["title"],
                          itemSubName: allProducts[index]["category"],
                          bannerText: "-20%",
                          bannerColor: Color(0xffDB3022),
                          newPriceColor: Color(0xffDB3022),
                          textDecoration: TextDecoration.lineThrough,
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: "New",
                          fontSize: 34.sp,
                          fontWeight: FontWeight.bold,
                        ),
                        CustomText(
                          text: "You’ve never seen it before!",
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                          textColors: Colors.grey,
                        ),
                      ],
                    ),
                    CustomText(
                      text: "View all",
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                SizedBox(
                  height: 290.h,
                  child: ListView.builder(
                    itemCount: allProducts.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: CustomListContainer(
                            imageOnTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => EComAdminCardScreen(
                                    product: allProducts[index],
                                  ),

                                ),
                              );
                            },
                            listImage: allProducts[index]["images"][0],
                            oldPrice: "12",
                            newPrice: allProducts[index]["price"],
                            itemName: allProducts[index]["title"],
                            itemSubName: allProducts[index]["category"],
                            bannerText: "NEW",
                            bannerColor: Colors.black,
                            newPriceColor: Color(0xffDB3022),
                            textDecoration: TextDecoration.lineThrough,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // List<Map<String, dynamic>> listOfItems1 = [
  //   {
  //     "image": "assets/images/product_pic_1.png",
  //     "oldPrice": "15\$",
  //     "newPrice": "12\$",
  //     "name": "Dorothy Perkins",
  //     "subName": "Evening Dress",
  //   },
  //   {
  //     "image": "assets/images/product_pic_2.png",
  //     "oldPrice": "15\$",
  //     "newPrice": "12\$",
  //     "name": "Sitlly",
  //     "subName": "Sport Dress",
  //   },
  //   {
  //     "image": "assets/images/product_pic_3.png",
  //     "oldPrice": "15\$",
  //     "newPrice": "12\$",
  //     "name": "Dorothy Perkins",
  //     "subName": "Evening Dress",
  //   },
  //   {
  //     "image": "assets/images/product_pic_4.png",
  //     "oldPrice": "15\$",
  //     "newPrice": "12\$",
  //     "name": "Sitlly",
  //     "subName": "Sport Dress",
  //   },
  // ];

  List<DocumentSnapshot> allProducts = [];


  _getProducts() async {
    FirebaseFirestore.instance.collection("products").snapshots().listen((
      QuerySnapshot snapShot,
    ) {
      allProducts.clear();
      snapShot.docs.forEach((e) {
        allProducts.add(e);
        setState(() {});
      });
    });

  }

  // List<Map<String, dynamic>> listOfItems2 = [
  //   {
  //     "image": "assets/images/product_pic_1.png",
  //     "oldPrice": "15\$",
  //     "newPrice": "12\$",
  //     "name": "Dorothy Perkins",
  //     "subName": "Evening Dress",
  //   },
  //   {
  //     "image": "assets/images/product_pic_2.png",
  //     "oldPrice": "15\$",
  //     "newPrice": "12\$",
  //     "name": "Sitlly",
  //     "subName": "Sport Dress",
  //   },
  //   {
  //     "image": "assets/images/product_pic_3.png",
  //     "oldPrice": "15\$",
  //     "newPrice": "12\$",
  //     "name": "Dorothy Perkins",
  //     "subName": "Evening Dress",
  //   },
  //   {
  //     "image": "assets/images/product_pic_4.png",
  //     "oldPrice": "15\$",
  //     "newPrice": "12\$",
  //     "name": "Sitlly",
  //     "subName": "Sport Dress",
  //   },
  // ];
}

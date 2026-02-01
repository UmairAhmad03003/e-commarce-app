import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_com_project/screens/home_screen/product_screen/product_bottom_bar_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_list_container.dart';
import '../../widgets/custom_text.dart';
import 'home_item_screen.dart';

class HomeMain extends StatefulWidget {
  const HomeMain({super.key});

  @override
  State<HomeMain> createState() => _HomeMainState();
}

class _HomeMainState extends State<HomeMain> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF9F9F9),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 536.h,
              width: double.infinity,
              child: Stack(
                children: [
                  Image.asset(
                    "assets/images/home_pic.png",
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                  Positioned(
                    top: 304.h,
                    left: 16.w,
                    child: CustomText(
                      text: "Fashion\nSale",
                      fontSize: 48.sp,
                      fontWeight: FontWeight.w900,
                      textColors: Colors.white,
                    ),
                  ),
                  Positioned(
                    top: 470.h,
                    left: 16.w,
                    child: CustomButton(
                      buttonHeight: 36.h,
                      buttonWidth: 160.w,
                      buttonColor: Color(0xffDB3022),
                      textButton: "Check",
                      ButtonTextColor: Colors.white,
                      fontSize: 14.sp,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HomeItemsScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 34.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: "New",
                        fontSize: 34.sp,
                        fontWeight: FontWeight.w700,
                        textColors: Colors.black,
                      ),
                      CustomText(
                        text: "You’ve never seen it before!",
                        textColors: Color(0xff9B9B9B),
                        fontWeight: FontWeight.w400,
                        fontSize: 11.sp,
                      ),
                    ],
                  ),
                  CustomText(
                    text: "View all",
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w400,
                    textColors: Colors.black,
                  ),
                ],
              ),
            ),
            SizedBox(height: 22.h),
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
                        listImage: allProducts[index]["images"][0],
                        oldPrice: "12",
                        newPrice: allProducts[index]["price"],
                        itemName: allProducts[index]["title"],
                        itemSubName: allProducts[index]["title"],
                        bannerText: "NEW",
                        bannerColor: Colors.black,
                        newPriceColor: Color(0xffDB3022),
                        textDecoration: TextDecoration.lineThrough,
                        imageOnTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => ProductButtomBar(
                                    product: allProducts[index],
                                  ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<DocumentSnapshot> allProducts = [];

  _getProducts() async {
    FirebaseFirestore.instance.collection("products").snapshots().listen((
      QuerySnapshot snapShot,
    ) {
      snapShot.docs.forEach((e) {
        allProducts.add(e);
        setState(() {});
      });
    });
  }

  @override
  void initState() {
    super.initState();
    _getProducts();
  }
}

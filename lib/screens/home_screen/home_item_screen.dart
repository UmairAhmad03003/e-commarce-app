import 'package:e_com_project/screens/home_screen/product_screen/product_bottom_bar_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/custom_list_container.dart';
import '../../widgets/custom_text.dart';

class HomeItemsScreen extends StatefulWidget {
  const HomeItemsScreen({super.key});

  @override
  State<HomeItemsScreen> createState() => _HomeItemsScreenState();
}

class _HomeItemsScreenState extends State<HomeItemsScreen> {
  List<Map<String, dynamic>> listOfItems1 = [
    {
      "image": "assets/images/product_pic_1.png",
      "oldPrice": "15\$",
      "newPrice": "12\$",
      "name": "Dorothy Perkins",
      "subName": "Evening Dress",
    },
    {
      "image": "assets/images/product_pic_2.png",
      "oldPrice": "15\$",
      "newPrice": "12\$",
      "name": "Sitlly",
      "subName": "Sport Dress",
    },
    {
      "image": "assets/images/product_pic_3.png",
      "oldPrice": "15\$",
      "newPrice": "12\$",
      "name": "Dorothy Perkins",
      "subName": "Evening Dress",
    },
    {
      "image": "assets/images/product_pic_4.png",
      "oldPrice": "15\$",
      "newPrice": "12\$",
      "name": "Sitlly",
      "subName": "Sport Dress",
    },
  ];
  List<Map<String, dynamic>> listOfItems2 = [
    {
      "image": "assets/images/product_pic_1.png",
      "oldPrice": "15\$",
      "newPrice": "12\$",
      "name": "Dorothy Perkins",
      "subName": "Evening Dress",
    },
    {
      "image": "assets/images/product_pic_2.png",
      "oldPrice": "15\$",
      "newPrice": "12\$",
      "name": "Sitlly",
      "subName": "Sport Dress",
    },
    {
      "image": "assets/images/product_pic_3.png",
      "oldPrice": "15\$",
      "newPrice": "12\$",
      "name": "Dorothy Perkins",
      "subName": "Evening Dress",
    },
    {
      "image": "assets/images/product_pic_4.png",
      "oldPrice": "15\$",
      "newPrice": "12\$",
      "name": "Sitlly",
      "subName": "Sport Dress",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  "assets/images/appbar_pic.png",
                  fit: BoxFit.cover,
                  height: 196.h,
                  width: double.infinity,
                ),
                Positioned(
                  bottom: 26.h,
                  left: 16.w,
                  child: CustomText(
                    text: "Street clothes",
                    fontSize: 34.sp,
                    fontWeight: FontWeight.w900,
                    textColors: Colors.white,
                  ),
                ),
              ],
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
                        text: "Sale",
                        fontSize: 34.sp,
                        fontWeight: FontWeight.w700,
                        textColors: Colors.black,
                      ),
                      CustomText(
                        text: "Super summer sale",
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
                itemCount: listOfItems1.length,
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
                              builder: (context) => ProductButtomBar(),
                            ),
                          );
                        },
                        listImage: listOfItems1[index]["image"],
                        oldPrice: listOfItems1[index]["oldPrice"],
                        newPrice: listOfItems1[index]["newPrice"],
                        itemName: listOfItems1[index]["name"],
                        itemSubName: listOfItems1[index]["subName"],
                        bannerText: "-20%",
                        bannerColor: Color(0xffDB3022),
                        newPriceColor: Color(0xffDB3022),
                        textDecoration: TextDecoration.lineThrough,
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 24.h),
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
                itemCount: listOfItems1.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: CustomListContainer(
                        listImage: listOfItems2[index]["image"],
                        oldPrice: listOfItems2[index]["oldPrice"],
                        itemName: listOfItems2[index]["name"],
                        itemSubName: listOfItems2[index]["subName"],
                        bannerText: "New",
                        bannerColor: Colors.black,
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}

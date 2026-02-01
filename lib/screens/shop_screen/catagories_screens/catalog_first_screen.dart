import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../widgets/custom_appbar.dart';
import '../../../widgets/custom_catalog_appbar.dart';
import '../../../widgets/custom_chip.dart';
import '../../../widgets/custom_text.dart';
import '../../home_screen/product_screen/product_bottom_bar_screen.dart';
import '../../home_screen/product_screen/product_card.dart';
import '../filtter_screens/filtter_list_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  List<Map<String, dynamic>> listOfContainer = [
    {
      "image": "assets/images/pullover_pic.png",
      "name": "Pullover",
      "subName": "Mango",
      "price": "51\$",
      "rating": 0.0,
      "currentIndex": false,
    },
    {
      "image": "assets/images/blouse_pic.png",
      "name": "Blouse",
      "subName": "Dorothy Perkins",
      "price": "34\$",
      "rating": 0.0,
      "currentIndex": false,
    },
    {
      "image": "assets/images/t_shirt_pic.png",
      "name": "T-shirt",
      "subName": "LOST Ink",
      "price": "12\$",
      "rating": 0.0,
      "currentIndex": false,
    },
    {
      "image": "assets/images/shirt_pic.png",
      "name": "Shirt",
      "subName": "Topshop",
      "price": "51\$",
      "rating": 0.0,
      "currentIndex": false,
    },
    {
      "image": "assets/images/t_shirt_pic.png",
      "name": "T-shirt",
      "subName": "LOST Ink",
      "price": "12\$",
      "rating": 0.0,
      "currentIndex": false,
    },
  ];
  int selectIndex = 0;
  List<String> listOfSheetText = [
    "Popular",
    "Newest",
    "Customer review",
    "Price: lowest to high",
    "Price: highest to low",
  ];

  void _priceListSheet(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          builder: (context, scrollController) {
            return Container(
              height: 352.h,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(34.r),
                  topRight: Radius.circular(34.r),
                ),
                color: Colors.white,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 14.h),
                    Center(
                      child: Container(
                        height: 6.h,
                        width: 60.w,
                        decoration: BoxDecoration(
                          color: Color(0xff9B9B9B),
                          borderRadius: BorderRadius.circular(3.r),
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Center(
                      child: CustomText(
                        text: "Sort by",
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 33.h),
                    SizedBox(
                      height: 352.h,
                      child: StatefulBuilder(
                        builder: (
                          BuildContext context,
                          StateSetter setModalState,
                        ) {
                          return ListView.builder(
                            itemCount: listOfSheetText.length,
                            controller: scrollController,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  setModalState(() {
                                    selectIndex = index;
                                  });
                                },
                                child: Container(
                                  height: 55.h,
                                  width: double.infinity,
                                  color:
                                      selectIndex == index
                                          ? Color(0xffDB3022)
                                          : Colors.transparent,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16.w,
                                    ),
                                    child: Row(
                                      children: [
                                        CustomText(
                                          textColors:
                                              selectIndex == index
                                                  ? Colors.white
                                                  : Colors.black,
                                          text: listOfSheetText[index],
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10.h),
          Container(
            height: 274.h,
            width: double.infinity,
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomAppbar(appBarActionIcon: Icons.search),
                SizedBox(height: 7.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: CustomText(
                    text: "Women’s tops",
                    fontSize: 34.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 20.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SingleChildScrollView(
                        clipBehavior: Clip.none,
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            CustomChip(chipText: "T-shirts"),
                            SizedBox(width: 7.w),
                            CustomChip(chipText: "Crop tops"),
                            SizedBox(width: 7.w),
                            CustomChip(chipText: "Sleeveless"),
                            SizedBox(width: 7.w),
                            CustomChip(chipText: "Shirts"),
                            SizedBox(width: 7.w),
                            CustomChip(chipText: "T-shirts"),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Container(
                        height: 30.h,
                        color: Colors.grey.shade50,
                        width: double.infinity,
                        child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 5.w),
                              child: Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) => FiltersListScreen(),
                                        ),
                                      );
                                    },
                                    child: Image.asset(
                                      "assets/icons/menu_icon.png",
                                      height: 24.h,
                                      width: 24.w,
                                    ),
                                  ),
                                  CustomText(
                                    text: "Filters",
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  Spacer(),
                                  Image.asset(
                                    "assets/icons/up_down_icon.png",
                                    height: 24.h,
                                    width: 24.w,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      _priceListSheet(context);
                                    },
                                    child: CustomText(
                                      text: "Price: lowest to high",
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  Spacer(),
                                  GestureDetector(
                                    onTap: () {},
                                    child: Image.asset(
                                      "assets/icons/view_icon.png",
                                      height: 24.h,
                                      width: 24.w,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: listOfContainer.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: 16.h,
                    left: 16.w,
                    right: 16.w,
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: 104.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ProductButtomBar(),
                                      ),
                                    );
                                  },
                                  child: Image.asset(
                                    listOfContainer[index]["image"],
                                    height: 104.h,
                                    width: 104.w,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 11.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomText(
                                  text:
                                      listOfContainer[index]["name"].toString(),
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                                CustomText(
                                  text:
                                      listOfContainer[index]["subName"]
                                          .toString(),
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w400,
                                  textColors: Colors.grey,
                                ),
                                SizedBox(height: 5.h),
                                Row(
                                  children: [
                                    RatingBar.builder(
                                      itemSize: 14.sp,
                                      itemCount: 5,
                                      unratedColor: Colors.grey.shade200,
                                      initialRating:
                                          (listOfContainer[index]["rating"] ??
                                                  0)
                                              .toDouble(),
                                      allowHalfRating: true,
                                      itemBuilder: (context, index) {
                                        return Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                        );
                                      },
                                      onRatingUpdate: (rating) {
                                        setState(() {
                                          listOfContainer[index]["rating"] =
                                              rating;
                                        });
                                      },
                                    ),
                                    SizedBox(width: 5.w),
                                    CustomText(
                                      text:
                                          "(${(listOfContainer[index]["rating"] ?? 0).toDouble().toStringAsFixed(1)})",
                                    ),
                                  ],
                                ),

                                SizedBox(height: 5.h),
                                CustomText(
                                  text:
                                      listOfContainer[index]["price"]
                                          .toString(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        right: -1.w,
                        bottom: -15.h,
                        child: Container(
                          height: 36.h,
                          width: 36.w,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.shade300,
                                blurRadius: 4.r,
                                spreadRadius: 0.r,
                                offset: Offset(0, 4),
                              ),
                            ],
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  listOfContainer[index]["currentIndex"] =
                                      !(listOfContainer[index]["currentIndex"]
                                          as bool);
                                });
                              },
                              child: Image.asset(
                                listOfContainer[index]["currentIndex"] == false
                                    ? "assets/icons/fav_icon.png.png"
                                    : "assets/icons/selected_fav_icon.png",
                                height: 24.h,
                                width: 24.w,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../widgets/custom_appbar.dart';
import '../../../../widgets/custom_floating_button.dart';
import '../../../../widgets/custom_text.dart';
import 'add_shipping_screen.dart';


class ShippingAddressHome extends StatefulWidget {
  const ShippingAddressHome({super.key});

  @override
  State<ShippingAddressHome> createState() => _ShippingAddressHomeState();
}

class _ShippingAddressHomeState extends State<ShippingAddressHome> {
  List<Map<String, dynamic>> listOfShippingAddresses = [
    {
      "name": "Jane Doe",
      "location": "3 Newbridge Court",
      "homeAddress": "Chino Hills, CA 91709, United States",
      "infoChanging": "Edit",
      "isCheck": false,
    },
    {
      "name": "Jane Doe",
      "location": "3 Newbridge Court",
      "homeAddress": "Chino Hills, CA 91709, United States",
      "infoChanging": "Edit",
      "isCheck": false,
    },
    {
      "name": "Jane Doe",
      "location": "3 Newbridge Court",
      "homeAddress": "Chino Hills, CA 91709, United States",
      "infoChanging": "Edit",
      "isCheck": false,
    },
    {
      "name": "Jane Doe",
      "location": "3 Newbridge Court",
      "homeAddress": "Chino Hills, CA 91709, United States",
      "infoChanging": "Edit",
      "isCheck": false,
    },
    {
      "name": "Jane Doe",
      "location": "3 Newbridge Court",
      "homeAddress": "Chino Hills, CA 91709, United States",
      "infoChanging": "Edit",
      "isCheck": false,
    },
    {
      "name": "Jane Doe",
      "location": "3 Newbridge Court",
      "homeAddress": "Chino Hills, CA 91709, United States",
      "infoChanging": "Edit",
      "isCheck": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 80.h),
        child: CustomFloatingButton(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddShippingAddress()),
            );
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppbar(appBarText: "Shipping Addresses"),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 700.h,
                    child: ListView.builder(
                      itemCount: listOfShippingAddresses.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 24.h),
                          child: Container(
                            height: 140.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.shade300,
                                  blurRadius: 25.r,
                                  spreadRadius: 0.r,
                                  offset: Offset(0.w, 1.h),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 18.h),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 23.w,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      CustomText(
                                        text:
                                        listOfShippingAddresses[index]["name"],
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      CustomText(
                                        text:
                                        listOfShippingAddresses[index]["infoChanging"],
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        textColors: Color(0xffDB3022),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(left: 23.w),
                                  child: CustomText(
                                    text:
                                    listOfShippingAddresses[index]["location"],
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(left: 23.w),
                                  child: CustomText(
                                    text:
                                    listOfShippingAddresses[index]["homeAddress"],
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),

                                Padding(
                                  padding: EdgeInsets.only(left: 11, top: 3.h),
                                  child: Row(
                                    children: [
                                      Checkbox(
                                        activeColor: Colors.black,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            4.r,
                                          ),
                                        ),
                                        side: BorderSide(
                                          width: 2.w,
                                          color: Colors.grey,
                                        ),
                                        value:
                                        listOfShippingAddresses[index]["isCheck"],
                                        onChanged: (value) {
                                          setState(() {
                                            listOfShippingAddresses[index]["isCheck"] =
                                            value!;
                                          });
                                        },
                                      ),
                                      CustomText(
                                        text: "Use as the shipping address",
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ],
                                  ),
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
            ),
          ],
        ),
      ),
    );
  }
}

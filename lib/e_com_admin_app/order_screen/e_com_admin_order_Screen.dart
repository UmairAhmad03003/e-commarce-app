import 'package:e_com_project/e_com_admin_app/order_screen/e_com_admin_order_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_text.dart';

class EComAdminOrderScreen extends StatefulWidget {
  const EComAdminOrderScreen({super.key});

  @override
  State<EComAdminOrderScreen> createState() => _EComAdminOrderScreenState();
}

class _EComAdminOrderScreenState extends State<EComAdminOrderScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SizedBox(
        child: ListView.builder(
          clipBehavior: Clip.none,
          itemCount: listOfOrders.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 24.h),
              child: Container(
                height: 164.h,
                width: 400.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 24.r,
                      spreadRadius: 0.r,
                      offset: Offset(0.w, 1.h),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 19.sp,
                    vertical: 5.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            text: listOfOrders[index]["orderNumber"],
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                          ),
                          CustomText(
                            text: listOfOrders[index]["orderDate"],
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            textColors: Colors.grey,
                          ),
                        ],
                      ),
                      SizedBox(height: 15.h),
                      Row(
                        children: [
                          CustomText(
                            text: "Tracking number:",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            textColors: Colors.grey,
                          ),
                          SizedBox(width: 10.w),
                          CustomText(
                            text: listOfOrders[index]["orderTrackingNumber"],
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            textColors: Colors.black,
                          ),
                        ],
                      ),
                      SizedBox(height: 5.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Quantity:  ",
                                  style: GoogleFonts.poppins(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey,
                                  ),
                                ),
                                TextSpan(
                                  text: listOfOrders[index]["orderQuantity"],
                                  style: GoogleFonts.poppins(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Total Amount:  ",
                                  style: GoogleFonts.poppins(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey,
                                  ),
                                ),
                                TextSpan(
                                  text: listOfOrders[index]["orderTotalAmount"],
                                  style: GoogleFonts.poppins(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 14.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomButton(
                            textButton: "Details",
                            fontSize: 14.sp,
                            buttonHeight: 36.h,
                            buttonWidth: 98.w,
                            ButtonTextColor: Colors.black,
                            buttonBorder: Border.all(
                              width: 1.w,
                              color: Colors.black,
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) =>
                                          EComAdminOrderDetailsScreen(),
                                ),
                              );
                            },
                          ),
                          CustomText(
                            text: "Delivered",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            textColors: Color(0xff2AA952),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  List<Map<String, dynamic>> listOfOrders = [
    {
      "orderNumber": "Order №1947034",
      "orderDate": "05-12-2019",
      "orderTrackingNumber": "IW3475453455",
      "orderQuantity": "3",
      "orderTotalAmount": "112\$",
    },
    {
      "orderNumber": "Order №1947034",
      "orderDate": "05-12-2019",
      "orderTrackingNumber": "IW3475453455",
      "orderQuantity": "2",
      "orderTotalAmount": "150\$",
    },
    {
      "orderNumber": "Order №1947034",
      "orderDate": "05-12-2019",
      "orderTrackingNumber": "IW3475453455",
      "orderQuantity": "6",
      "orderTotalAmount": "222\$",
    },
    {
      "orderNumber": "Order №1947034",
      "orderDate": "05-12-2019",
      "orderTrackingNumber": "IW3475453455",
      "orderQuantity": "1",
      "orderTotalAmount": "52\$",
    },
    {
      "orderNumber": "Order №1947034",
      "orderDate": "05-12-2019",
      "orderTrackingNumber": "IW3475453455",
      "orderQuantity": "9",
      "orderTotalAmount": "312\$",
    },
  ];
}

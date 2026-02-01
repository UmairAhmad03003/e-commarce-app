import 'package:e_com_project/screens/profile_screen/setting_screens/order_tabbar_screen.dart';
import 'package:e_com_project/screens/profile_screen/setting_screens/setting_home_Screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/custom_appbar.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/reuse_profile_text_row.dart';
import '../bag_screen/payment_screens/payment_card_screen.dart';
import '../bag_screen/payment_screens/shipping_address_screens/shipping_address_home_screen.dart';
import '../home_screen/rating&review_screen/clint_rating_home_screen.dart';
import 'my_order_screen.dart';

class ProfileHomeScreen extends StatefulWidget {
  const ProfileHomeScreen({super.key});

  @override
  State<ProfileHomeScreen> createState() => _ProfileHomeScreenState();
}

class _ProfileHomeScreenState extends State<ProfileHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppbar(appBarActionIcon: Icons.search),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 18.h),
                  CustomText(
                    text: "My profile",
                    fontSize: 34.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    children: [
                      Container(
                        height: 64.h,
                        width: 64.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: Center(
                          child: Image.asset(
                            "assets/images/profile_dp.png",
                            height: 64.h,
                            width: 64.w,
                          ),
                        ),
                      ),
                      SizedBox(width: 19.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: "Matilda Brown",
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w400,
                          ),
                          CustomText(
                            text: "matildabrown@mail.com",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            textColors: Color(0xff9B9B9B),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 46.h),
                  ReuseProfileTextRow(
                    title: "My orders",
                    subTitle: "Already have 12 orders",
                    onPressedIcon: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => OrderTabBar()),
                      );
                    },
                  ),
                  SizedBox(height: 30.h),
                  ReuseProfileTextRow(
                    title: "Shipping addresses",
                    subTitle: "3 ddresses",
                    onPressedIcon: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ShippingAddressHome(),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 30.h),
                  ReuseProfileTextRow(
                    title: "Payment methods",
                    subTitle: "Visa  **34",
                    onPressedIcon: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PaymentCardScreen(),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 30.h),
                  ReuseProfileTextRow(
                    title: "Promocodes",
                    subTitle: "You have special promocodes",
                    onPressedIcon: () {},
                  ),
                  SizedBox(height: 30.h),
                  ReuseProfileTextRow(
                    title: "My reviews",
                    subTitle: "Reviews for 4 items",
                    onPressedIcon: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RatingReviewHomeScreen(),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 30.h),
                  ReuseProfileTextRow(
                    title: "Settings",
                    subTitle: "Notifications, password",
                    onPressedIcon: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SettingHomeScreen(),
                        ),
                      );
                    },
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

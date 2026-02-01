import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'admin_catgory_screen_tabbar.dart';
import 'admin_order_screen_tabbar.dart';
import 'home_screen/e_Com_admin_home_Screen.dart';

class EComAdminButtomBar extends StatefulWidget {
  const EComAdminButtomBar({super.key});

  @override
  State<EComAdminButtomBar> createState() => _EComAdminButtomBarState();
}

class _EComAdminButtomBarState extends State<EComAdminButtomBar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: buttomNavScreens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        showSelectedLabels: true,
        selectedLabelStyle: GoogleFonts.poppins(
          color: Color(0xffDB3022),
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: GoogleFonts.poppins(
          color: Color(0xff9B9B9B),
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
        ),
        selectedItemColor: const Color(0xffDB3022),
        unselectedItemColor: Color(0xff9B9B9B),
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon:
            currentIndex == 0
                ? Image.asset(
              "assets/icons/home_red_icon.png",
              height: 30.h,
              width: 30.w,
            )
                : Image.asset(
              "assets/icons/home_icon.png",
              height: 30.h,
              width: 30.w,
              // color: currentIndex == 0 ? Colors.red : Colors.black,
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon:
            currentIndex == 1
                ? Image.asset(
              "assets/icons/shop_red_icon.png",
              height: 30.h,
              width: 30.w,
            )
                : Image.asset(
              "assets/icons/shop_icon.png",
              height: 30.h,
              width: 30.w,
              // color: currentIndex == 1 ? Colors.red : Colors.black,
            ),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon:
            currentIndex == 2
                ? Image.asset(
              "assets/icons/bag_red_icon.png",
              height: 30.h,
              width: 30.w,
            )
                : Image.asset(
              "assets/icons/bag_icon.png",
              height: 30.h,
              width: 30.w,
              // color: currentIndex == 2 ? Colors.red : Colors.black,
            ),
            label: "Order",
          ),

        ],
      ),
    );
  }
  List buttomNavScreens = [];

  @override
  void initState() {
    buttomNavScreens = [
      EComAdminHomeScreen(),
      EComAdminCategoryScreen(),
      AdminOrderScreenTabbar(),

    ];
    super.initState();
  }

  int currentIndex = 0;

}

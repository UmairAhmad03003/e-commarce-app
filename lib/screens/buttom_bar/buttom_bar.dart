import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../bag_screen/bag_home_screen.dart';
import '../favorite_screen/fav_home_screen.dart';
import '../home_screen/home_main_screen.dart';
import '../profile_screen/profile_home_screen.dart';
import '../shop_screen/catagories_screens/catagories_tabbar_screen.dart';


class ButtomNavBar extends StatefulWidget {
  const ButtomNavBar({super.key});

  @override
  State<ButtomNavBar> createState() => _ButtomNavBarState();
}

class _ButtomNavBarState extends State<ButtomNavBar> {
  List buttomNavScreens = [];

  @override
  void initState() {
    buttomNavScreens = [
      HomeMain(),
      CategoriesTabbar(),
      BagHomeScreen(),
      FavHomeScreen(),
      ProfileHomeScreen(),
    ];
    super.initState();
  }

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: buttomNavScreens[currentIndex],
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12.r),
          topRight: Radius.circular(12.r),
        ),
        child: BottomNavigationBar(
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
              label: "Shop",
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
              label: "Bag",
            ),
            BottomNavigationBarItem(
              icon:
              currentIndex == 3
                  ? Image.asset(
                "assets/icons/fav_red_icon.png",
                height: 30.h,
                width: 30.w,
              )
                  : Image.asset(
                "assets/icons/button_bar_fav_icon.png",
                height: 30.h,
                width: 30.w,
                // color: currentIndex == 3 ? Colors.red : Colors.black,
              ),
              label: "Favitories",
            ),
            BottomNavigationBarItem(
              icon:
              currentIndex == 4
                  ? Image.asset(
                "assets/icons/profile_red_icon.png",
                height: 30.h,
                width: 30.w,
              )
                  : Image.asset(
                "assets/icons/profile_icon.png",
                height: 30.h,
                width: 30.w,
                // color: currentIndex == 4 ? Colors.red : Colors.black,
              ),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}

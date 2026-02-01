import 'package:e_com_project/e_com_admin_app/order_screen/e_com_admin_order_Screen.dart';
import 'package:e_com_project/e_com_admin_app/order_screen/e_com_admin_order_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/custom_appbar.dart';
import '../widgets/custom_text.dart';

class AdminOrderScreenTabbar extends StatefulWidget {
  const AdminOrderScreenTabbar({super.key});

  @override
  State<AdminOrderScreenTabbar> createState() => _AdminOrderScreenTabbarState();
}

class _AdminOrderScreenTabbarState extends State<AdminOrderScreenTabbar>
    with TickerProviderStateMixin {
  late List<Tab> listOfOrderScreens;
  late TabController _tabController;

  @override
  void initState() {
    listOfOrderScreens = [
      Tab(text: "Delivered"),
      Tab(text: "Processing"),
      Tab(text: "Cancelled"),
    ];
    _tabController = TabController(
      length: listOfOrderScreens.length,
      vsync: this,
    );
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        toolbarHeight: 60.h,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_outlined),
        ),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.search))],
      ),
      backgroundColor: Colors.grey.shade100,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 30.h),
                CustomText(
                  text: "All Orders",
                  fontSize: 34.sp,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: 24.h),
                SizedBox(
                  height: 35.h,
                  width: double.infinity,
                  child: TabBar(
                    dividerColor: Colors.transparent,
                    indicatorColor: Colors.transparent,
                    unselectedLabelColor: Colors.black,
                    unselectedLabelStyle: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    overlayColor: WidgetStatePropertyAll(Colors.transparent),
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(29.r),
                    ),
                    labelStyle: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    controller: _tabController,
                    labelColor: Colors.white,
                    tabs: listOfOrderScreens,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 30.h,
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: TabBarView(
                controller: _tabController,
                children: [
                  EComAdminOrderScreen(),
                  EComAdminOrderScreen(),
                  EComAdminOrderScreen(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

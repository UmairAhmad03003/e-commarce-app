
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../widgets/custom_appbar.dart';
import '../../../widgets/custom_text.dart';
import '../my_order_screen.dart';

class OrderTabBar extends StatefulWidget {
  const OrderTabBar({super.key});

  @override
  State<OrderTabBar> createState() => _OrderTabBarState();
}

class _OrderTabBarState extends State<OrderTabBar>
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
      backgroundColor: Colors.grey.shade100,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomAppbar(appBarActionIcon: Icons.search),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 30.h),
                CustomText(
                  text: "My Orders",
                  fontSize: 34.sp,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: 24.h),
                SizedBox(
                  height: 40.h,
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
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: TabBarView(
                controller: _tabController,
                children: [MyOrderScreen(), MyOrderScreen(), MyOrderScreen()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

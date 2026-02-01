
import 'package:e_com_project/screens/shop_screen/catagories_screens/women_catagorie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../widgets/custom_appbar.dart';
import 'kid_catagorie_screen.dart';
import 'men_catagorie.dart';


class CategoriesTabbar extends StatefulWidget {
  const CategoriesTabbar({super.key});

  @override
  State<CategoriesTabbar> createState() => _CategoriesTabbarState();
}

class _CategoriesTabbarState extends State<CategoriesTabbar>
    with TickerProviderStateMixin {
  late TabController _tabController;

  late List<Tab> listOfTabs;

  @override
  void initState() {
    listOfTabs = [Tab(text: "Women"), Tab(text: "Men"), Tab(text: "Kids")];
    _tabController = TabController(length: 3, vsync: this);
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
        children: [
          CustomAppbar(
            appBarText: "Categories",
            appBarActionIcon: Icons.search,
            toolBarHeight: 80.h,
          ),
          Container(
            height: 44.h,
            width: double.infinity,
            decoration: BoxDecoration(color: Colors.grey.shade100),
            child: TabBar(
              dividerColor: Colors.transparent,
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorColor: Color(0xffDB3022),
              labelColor: Colors.black,
              indicatorWeight: 3.w,
              controller: _tabController,
              tabs: listOfTabs,
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [WomenCategories(), MenCategories(), KidsCategories()],
            ),
          ),
        ],
      ),
    );
  }
}

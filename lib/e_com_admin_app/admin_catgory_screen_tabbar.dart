import 'package:e_com_project/screens/shop_screen/catagories_screens/women_catagorie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../widgets/custom_appbar.dart';
import '../screens/shop_screen/catagories_screens/kid_catagorie_screen.dart';
import '../screens/shop_screen/catagories_screens/men_catagorie.dart';
import 'category_screen/admin_add_category_screen.dart';
import 'category_screen/e_com_woman_category_screen.dart';

class EComAdminCategoryScreen extends StatefulWidget {
  const EComAdminCategoryScreen({super.key});

  @override
  State<EComAdminCategoryScreen> createState() =>
      _EComAdminCategoryScreenState();
}

class _EComAdminCategoryScreenState extends State<EComAdminCategoryScreen>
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
      appBar: AppBar(
        title: Text("Categories"),
        backgroundColor: Colors.amber,
        centerTitle: true,
        toolbarHeight: 60.h,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back_ios_new_outlined),
        ),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.search))],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AdminAddCategoryScreen()),
          );
        },
        backgroundColor: Colors.red,
        child: Icon(Icons.add, color: Colors.white),
      ),
      backgroundColor: Colors.grey.shade100,
      body: Column(
        children: [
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
              children: [EComWomanCategoryScreen(), MenCategories(), KidsCategories()],
            ),
          ),
        ],
      ),
    );
  }
}

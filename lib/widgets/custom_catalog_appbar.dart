import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_chip.dart';
import 'custom_text.dart';

class CustomCatalogAppBar extends StatefulWidget {
  String? appBarText;
  String? logoText;
  VoidCallback? priceTextOnTap;
  VoidCallback? viewIconOnTap;
  VoidCallback? filterIconOnTap;

  CustomCatalogAppBar({
    super.key,
    this.appBarText,
    this.logoText,
    this.priceTextOnTap,
    this.viewIconOnTap,
    this.filterIconOnTap,
  });

  @override
  State<CustomCatalogAppBar> createState() => _CustomCatalogAppBarState();
}

class _CustomCatalogAppBarState extends State<CustomCatalogAppBar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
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
          SizedBox(height: 18.h),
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
                        onTap: widget.filterIconOnTap,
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
                        onTap: widget.priceTextOnTap,
                        child: CustomText(
                          text: "Price: lowest to high",
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Spacer(),
                      GestureDetector(
                        onTap: widget.viewIconOnTap,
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
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../widgets/custom_appbar.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text.dart';
import '../../home_screen/product_screen/product_bottom_bar_screen.dart';

class FlitterScreen extends StatefulWidget {
  const FlitterScreen({super.key});

  @override
  State<FlitterScreen> createState() => _FlitterScreenState();
}

class _FlitterScreenState extends State<FlitterScreen> {
  List<Map<String, dynamic>> listOfColorsContainer = [
    {"color": Colors.black, "isSelected": false},
    {"color": Colors.grey.shade100, "isSelected": false},
    {"color": Color(0xffB82222), "isSelected": false},
    {"color": Color(0xffBEA9A9), "isSelected": false},
    {"color": Color(0xffE2BB8D), "isSelected": false},
    {"color": Color(0xff151867), "isSelected": false},
  ]; // Colors Container List...
  List<Color> selectedColors =
      []; // Colors Container Adding or Removing List...

  List<Map<String, dynamic>> listOfSizesContainers = [
    {"size": "X", "isCheck": false},
    {"size": "S", "isCheck": false},
    {"size": "M", "isCheck": false},
    {"size": "L", "isCheck": false},
    {"size": "XL", "isCheck": false},
  ]; // Size Container List...
  List<String> checkContainers =
      []; //List of Checked Container adding and Removing List...

  List<Map<String, dynamic>> listOfCategoryContainer = [
    {"category": "All", "isDone": false},
    {"category": "Women", "isDone": false},
    {"category": "Men", "isDone": false},
    {"category": "Boys", "isDone": false},
    {"category": "Girls", "isDone": false},
  ]; // Category Container List...
  List<String> doneContainers =
      []; // List of Done Container adding and Removing List...

  RangeValues _rangeValue = RangeValues(0, 200);
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppbar(appBarText: "Filters", toolBarHeight: 80.h),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: CustomText(
                text: "Price range",
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10.h),
            //Range Slider...
            Container(
              height: 100.h,
              width: double.infinity,
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: "\$${_rangeValue.start.round()}",
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        CustomText(
                          text: "\$${_rangeValue.end.round()}",
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ),
                  // Range Slider...
                  RangeSlider(
                    values: _rangeValue,
                    activeColor: Colors.red,
                    inactiveColor: Colors.grey,
                    min: 0,
                    max: 200,
                    onChanged: (updateValue) {
                      setState(() {
                        _rangeValue = updateValue;
                      });
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: CustomText(
                text: "Colors",
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            // Colors Container...
            Container(
              height: 100.h,
              width: double.infinity,
              color: Colors.white,
              child: SizedBox(
                height: 70.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: listOfColorsContainer.length,
                  itemBuilder: (context, index) {
                    final item = listOfColorsContainer[index];
                    bool isSelected = item["isSelected"];
                    return Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                item["isSelected"] = !item["isSelected"];
                                if (item["isSelected"] == true) {
                                  selectedColors.add(item["color"]);
                                } else {
                                  selectedColors.remove(item["color"]);
                                }
                              });
                            },
                            child: Container(
                              height: 44.h,
                              width: 44.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  width: 1.w,
                                  color:
                                      isSelected
                                          ? Color(0xffDB3022)
                                          : Colors.transparent,
                                ),
                              ),
                              child: Center(
                                child: Container(
                                  height: 36.h,
                                  width: 36.w,
                                  decoration: BoxDecoration(
                                    color:
                                        listOfColorsContainer[index]["color"],
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: CustomText(
                text: "Sizes",
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            // Size Container....
            Container(
              height: 100.h,
              width: double.infinity,
              color: Colors.white,
              child: ListView.builder(
                itemCount: listOfSizesContainers.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final item = listOfSizesContainers[index];
                  bool isChecked = item["isCheck"];
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 28.h,
                    ),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          item["isCheck"] = !item["isCheck"];
                          if (item["isCheck"] == true) {
                            checkContainers.add(item["size"]);
                          } else {
                            checkContainers.remove(item["size"]);
                          }
                        });
                      },
                      child: Container(
                        height: 40.h,
                        width: 40.w,
                        decoration: BoxDecoration(
                          color: isChecked ? Color(0xffDB3022) : Colors.white,
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(
                            width: 1.w,
                            color:
                                isChecked
                                    ? Colors.transparent
                                    : Color(0xff9B9B9B),
                          ),
                        ),
                        child: Center(
                          child: CustomText(
                            text: listOfSizesContainers[index]["size"],
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            textColors: isChecked ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: CustomText(
                text: "Category",
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            // Category Container...
            Container(
              height: 150.h,
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.white),
              child: Center(
                child: GridView.builder(
                  itemCount: listOfCategoryContainer.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 5,
                    crossAxisSpacing: 5,
                    childAspectRatio: 2.5,
                  ),
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final item = listOfCategoryContainer[index];
                    bool isDone = item["isDone"];
                    return Center(
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            item["isDone"] = !item["isDone"];
                            if (item["isDone"] == true) {
                              doneContainers.add(item["category"]);
                            } else {
                              doneContainers.remove(item["category"]);
                            }
                          });
                        },
                        child: Container(
                          height: 40.h,
                          width: 100.w,
                          decoration: BoxDecoration(
                            color: isDone ? Color(0xffDB3022) : Colors.white,
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(
                              width: 1.w,
                              color:
                                  isDone
                                      ? Colors.transparent
                                      : Color(0xff9B9B9B),
                            ),
                          ),
                          child: Center(
                            child: CustomText(
                              text: listOfCategoryContainer[index]["category"],
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              textColors: isDone ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 15.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: "Brand",
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      CustomText(
                        text: "adidas Originals, Jack & Jones, s.Oliver",
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        textColors: Colors.grey,
                      ),
                    ],
                  ),
                  Icon(Icons.arrow_forward_ios_rounded, size: 24.sp),
                ],
              ),
            ),
            // text Row...
            SizedBox(height: 15.h),
            // Conditional Button...
            Container(
              height: 104.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade200,
                    blurRadius: 8.r,
                    spreadRadius: 0.r,
                    offset: Offset(0.w, -4.h),
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomButton(
                          textButton: 'Discard',
                          buttonColor:
                              isSelected ? Color(0xffDB3022) : Colors.white,
                          buttonBorder: Border.all(
                            width: 1.w,
                            color:
                                isSelected ? Colors.transparent : Colors.black,
                          ),
                          ButtonTextColor:
                              isSelected ? Colors.white : Colors.black,
                          fontSize: 16.sp,
                          buttonWidth: 160.w,
                          buttonHeight: 36.h,
                          onTap: () {
                            setState(() {
                              isSelected = true;
                            });
                          },
                        ),
                        CustomButton(
                          textButton: 'Apply',
                          buttonColor:
                              isSelected ? Colors.white : Color(0xffDB3022),
                          buttonBorder: Border.all(
                            width: 1.w,
                            color:
                                isSelected ? Colors.black : Colors.transparent,
                          ),
                          ButtonTextColor:
                              isSelected ? Colors.black : Colors.white,
                          fontSize: 16.sp,
                          buttonWidth: 160.w,
                          buttonHeight: 36.h,
                          onTap: () {
                            setState(() {
                              isSelected = false;
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProductButtomBar(),
                                ),
                              );
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

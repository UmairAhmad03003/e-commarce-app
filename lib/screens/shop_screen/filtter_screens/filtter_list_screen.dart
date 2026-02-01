
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../widgets/custom_appbar.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text.dart';
import 'filtter_home_screen.dart';


class FiltersListScreen extends StatefulWidget {
  const FiltersListScreen({super.key});

  @override
  State<FiltersListScreen> createState() => _FiltersListScreenState();
}

class _FiltersListScreenState extends State<FiltersListScreen> {
  List<Map<String, dynamic>> listOfFilter = [
    {"name": "adidas", "isSelected": false},
    {"name": "adidas Originals", "isSelected": false},
    {"name": "Blend", "isSelected": false},
    {"name": "Boutique Moschino", "isSelected": false},
    {"name": "Champion", "isSelected": false},
    {"name": "Diesel", "isSelected": false},
    {"name": "Jack & Jones", "isSelected": false},
    {"name": "Naf Naf", "isSelected": false},
    {"name": "Red Valentino", "isSelected": false},
    {"name": "s.Oliver", "isSelected": false},
  ];
  List<String> listOfIsSelected = [];

  void _selectCheckBox(bool? newValue, int index) {
    final item = listOfFilter[index];
    setState(() {
      item["isSelected"] = newValue;
      if (newValue == true) {
        listOfIsSelected.add(item["name"]);
      } else {
        listOfIsSelected.remove(item["name"]);
      }
    });
  }

  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomAppbar(appBarText: "Brand", toolBarHeight: 50.h),
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Container(
                height: 50.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(23.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade100,
                      spreadRadius: 0.r,
                      blurRadius: 8.r,
                      offset: Offset(0.w, 1.h),
                    ),
                  ],
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderSide: BorderSide.none),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    hintText: "Search",
                    hintStyle: GoogleFonts.poppins(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey,
                    ),
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            SizedBox(
              height: 530.h,
              child: ListView.builder(
                itemCount: listOfFilter.length,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final item = listOfFilter[index];
                  final isSelected = item["isSelected"];
                  return ListTile(
                    leading: CustomText(
                      text: item["name"],
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      textColors: isSelected ? Colors.red : Colors.black,
                    ),
                    trailing: Checkbox(
                      value: isSelected,
                      activeColor: Colors.red,
                      onChanged: (bool? value) {
                        bool newValue = !isSelected;
                        _selectCheckBox(newValue, index);
                      },
                    ),
                    onTap: () {
                      bool newValue = !isSelected;
                      _selectCheckBox(newValue, index);
                    },
                  );
                },
              ),
            ),
            SizedBox(height: 85.h),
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
                                  builder: (context) => FlitterScreen(),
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


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../widgets/custom_text.dart';
import 'catalog_first_screen.dart';


class WomenCategories extends StatefulWidget {
  const WomenCategories({super.key});

  @override
  State<WomenCategories> createState() => _WomenCategoriesState();
}

class _WomenCategoriesState extends State<WomenCategories> {
  List<Map<String, dynamic>> listOfContainer = [
    {"image": "assets/images/new_pic.png", "name": "New"},
    {"image": "assets/images/clothes_pic.png", "name": "Clothes"},
    {"image": "assets/images/shoes_pic.png", "name": "Shoes"},
    {"image": "assets/images/Accesories_pic.png", "name": "Accesories"},

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ListView.builder(
                itemCount: listOfContainer.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(top: 16.h),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CatalogScreen(),
                          ),
                        );
                      },
                      child: Container(
                        height: 100.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: Colors.white,
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(left: 23.w),
                              child: CustomText(
                                text:
                                listOfContainer[index]["name"],
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Spacer(),
                            Image.asset(
                              listOfContainer[index]["image"],
                              height: 100.h,
                              fit: BoxFit.contain,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}

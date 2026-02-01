import 'package:e_com_project/screens/home_screen/product_screen/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text.dart';

class ProductButtomBar extends StatefulWidget {
  final product;

  const ProductButtomBar({super.key, this.product});

  @override
  State<ProductButtomBar> createState() => _ProductButtomBarState();
}

class _ProductButtomBarState extends State<ProductButtomBar> {
  List<Map<String, dynamic>> listOfSizes = [
    {"size": "XS", "isSelected": false},
    {"size": "S", "isSelected": false},
    {"size": "M", "isSelected": false},
    {"size": "L", "isSelected": false},
    {"size": "XL", "isSelected": false},
  ];
  List<String> listOfAddSizes = [];

  void _addToCart() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          builder: (context, scrollController) {
            return Container(
              height: 100.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(34.r),
                  topLeft: Radius.circular(34.r),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 14.h),
                    Container(
                      height: 6.h,
                      width: 60.w,
                      decoration: BoxDecoration(
                        color: Color(0xff9B9B9B),
                        borderRadius: BorderRadius.circular(3.r),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    CustomText(
                      text: "Select size",
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 22.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: SizedBox(
                        height: 110.h,
                        child: StatefulBuilder(
                          builder: (
                            BuildContext context,
                            StateSetter setModalState,
                          ) {
                            return GridView.builder(
                              itemCount: listOfSizes.length,
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    mainAxisSpacing: 16.h,
                                    crossAxisSpacing: 22.w,
                                    childAspectRatio: 2.5,
                                  ),
                              itemBuilder: (context, index) {
                                final item = listOfSizes[index];
                                bool isSelected = item["isSelected"];
                                return InkWell(
                                  onTap: () {
                                    setModalState(() {
                                      setState(() {
                                        item["isSelected"] =
                                            !item["isSelected"];
                                        if (item["isSelected"] == true) {
                                          listOfAddSizes.add(item["size"]);
                                        } else {
                                          listOfAddSizes.remove(item["size"]);
                                        }
                                      });
                                    });
                                  },
                                  child: Container(
                                    width: 100.w,
                                    decoration: BoxDecoration(
                                      color:
                                          isSelected
                                              ? Colors.red
                                              : Colors.white,
                                      borderRadius: BorderRadius.circular(8.r),
                                      border: Border.all(
                                        width: 1.w,
                                        color:
                                            isSelected
                                                ? Colors.red
                                                : Color(0xff9B9B9B),
                                      ),
                                    ),
                                    child: Center(
                                      child: CustomText(
                                        text: listOfSizes[index]["size"],
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        textColors:
                                            isSelected
                                                ? Colors.white
                                                : Colors.black,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ),
                    Divider(thickness: 0.4.h, color: Color(0xff9B9B9B)),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 16.h,
                        horizontal: 16.w,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            text: "Size info",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                          ),
                          Icon(Icons.arrow_forward_ios_outlined),
                        ],
                      ),
                    ),
                    Divider(thickness: 0.4.h, color: Color(0xff9B9B9B)),
                    SizedBox(height: 24.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: CustomButton(
                        textButton: "ADD TO CART",
                        fontSize: 14.sp,
                        buttonColor: Color(0xffDB3022),
                        buttonHeight: 48.h,
                        ButtonTextColor: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade300,
                            blurRadius: 8.r,
                            spreadRadius: 0.r,
                            offset: Offset(0.w, 4.h),
                          ),
                        ],
                        onTap: () {},
                      ),
                    ),
                    SizedBox(height: 30.h),
                    Container(
                      height: 5.h,
                      width: 134.w,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: SingleChildScrollView(child: ProductCard(product: widget.product)),
      backgroundColor: Color(0xffF9F9F9),
    );
  }
}

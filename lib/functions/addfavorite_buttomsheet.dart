import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';

class AddfavoriteButtomsheet extends StatefulWidget {
  final List<Map<String, dynamic>>? listOfSelectSize;
  final List<String>? listOfSelectedSizes;

  AddfavoriteButtomsheet({
    super.key,
    this.listOfSelectedSizes,
    this.listOfSelectSize,
  });

  @override
  State<AddfavoriteButtomsheet> createState() => _AddfavoriteButtomsheetState();
}

class _AddfavoriteButtomsheetState extends State<AddfavoriteButtomsheet> {
  @override
  Widget build(BuildContext context) {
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
                          itemCount: widget.listOfSelectSize?.length,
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
                            final item = widget.listOfSelectSize?[index];
                            bool isSelected = item?["isSelected"];
                            return InkWell(
                              onTap: () {
                                setModalState(() {
                                  setState(() {
                                    item?["isSelected"] = !item["isSelected"];
                                    if (item?["isSelected"] == true) {
                                      widget.listOfSelectedSizes?.add(item?["size"]);
                                    } else {
                                      widget.listOfSelectedSizes?.remove(item?["size"]);
                                    }
                                  });
                                });
                              },
                              child: Container(
                                width: 100.w,
                                decoration: BoxDecoration(
                                  color: isSelected ? Colors.red : Colors.white,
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
                                    text: widget.listOfSelectSize?[index]["size"],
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
                    textButton: "ADD TO FAVORITES",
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
  }
}

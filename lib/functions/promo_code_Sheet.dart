import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_promocode_textfield.dart';
import '../widgets/custom_text.dart';

class PromoCodeSheet extends StatefulWidget {

  final List<Map<String,dynamic>>? listOfPromoCode;

  const PromoCodeSheet({super.key,this.listOfPromoCode});

  @override
  State<PromoCodeSheet> createState() => _PromoCodeSheetState();
}

class _PromoCodeSheetState extends State<PromoCodeSheet> {
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      minChildSize: 0.5,
      maxChildSize: 0.85,
      initialChildSize: 0.5,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(34.r),
              topLeft: Radius.circular(34.r),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: ListView(
              clipBehavior: Clip.none,
              controller: scrollController,
              children: [
                SizedBox(height: 14.h),
                Center(
                  child: Container(
                    height: 6.h,
                    width: 60.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3.r),
                      color: Color(0xff9B9B9B),
                    ),
                  ),
                ),
                SizedBox(height: 32.h),
                CustomPromocodeTextfield(),
                SizedBox(height: 32.h),
                CustomText(
                  text: "Your Promo Codes",
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: 18.h),
                ListView.builder(
                  clipBehavior: Clip.none,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: widget.listOfPromoCode?.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 24.h),
                      child: Container(
                        height: 80.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade300,
                              spreadRadius: 0.r,
                              blurRadius: 25.r,
                              offset: Offset(0.w, 1.h),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Stack(
                              children: [
                                Image.asset(
                                  widget.listOfPromoCode?[index]["offerDp"],
                                  height: 80.h,
                                  width: 80.w,
                                  fit: BoxFit.cover,
                                ),
                                Positioned(
                                  top: 10.h,
                                  left: 10.w,
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          CustomText(
                                            text:
                                            widget.listOfPromoCode?[index]["offerPercentText"],
                                            fontSize: 34.sp,
                                            fontWeight: FontWeight.w700,
                                            textColors: Colors.white,
                                          ),
                                          Column(
                                            children: [
                                              CustomText(
                                                text:
                                                widget.listOfPromoCode?[index]["offerPercentLogo"],
                                                fontSize: 14.sp,
                                                fontWeight:
                                                FontWeight.w700,
                                                textColors:
                                                Colors.white,
                                              ),
                                              CustomText(
                                                text:
                                                widget.listOfPromoCode?[index]["offerNews"],
                                                fontSize: 14.sp,
                                                fontWeight:
                                                FontWeight.w700,
                                                textColors:
                                                Colors.white,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                ),
                                child: Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text:
                                          widget.listOfPromoCode?[index]["offerName"],
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        CustomText(
                                          text:
                                          widget.listOfPromoCode?[index]["offerCode"],
                                          fontSize: 11.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ],
                                    ),
                                    Spacer(),
                                    Column(
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      children: [
                                        CustomText(
                                          text: "6 days remaining",
                                          fontSize: 8.sp,
                                          fontWeight: FontWeight.w500,
                                          textColors: Color(0xff9B9B9B),
                                        ),
                                        SizedBox(height: 10.h),
                                        CustomButton(
                                          textButton: "Apply",
                                          fontSize: 14.sp,
                                          buttonHeight: 36.h,
                                          buttonWidth: 93,
                                          buttonColor: Color(
                                            0xffDB3022,
                                          ),
                                          ButtonTextColor: Colors.white,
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
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

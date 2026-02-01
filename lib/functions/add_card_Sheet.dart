import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_textfield.dart';

class AddCardSheet extends StatefulWidget {
  const AddCardSheet({super.key});

  @override
  State<AddCardSheet> createState() => _AddCardSheetState();
}

class _AddCardSheetState extends State<AddCardSheet> {
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      maxChildSize: 0.9,
      minChildSize: 0.5,
      initialChildSize: 0.5,
      expand: false,
      builder: (context, scrollController) {
        bool? isDone = false;
        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(35.r),
              topRight: Radius.circular(35.r),
            ),
            color: Colors.white,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: StatefulBuilder(
              builder: (context, setModalState) {
                return ListView(
                  clipBehavior: Clip.none,
                  controller: scrollController,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 15.h),
                        Center(
                          child: Container(
                            height: 6.h,
                            width: 60.w,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(3.r),
                            ),
                          ),
                        ),
                        SizedBox(height: 26.h),
                        Center(
                          child: CustomText(
                            text: "Add new card",
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 18.h),
                        CustomTextfield(
                          obsecureText: false,
                          hintText: "Name on card",
                          hintTextPadingVertical: 12.h,
                          hintTextColor: Colors.grey,
                        ),
                        SizedBox(height: 18.h),
                        CustomTextfield(
                          obsecureText: false,
                          hintText: "Card number",
                          hintTextPadingVertical: 12.h,
                          keyboardType: TextInputType.datetime,
                          hintTextColor: Colors.grey,
                          suffixWidget: Image.asset(
                            "assets/images/master_card.png",
                            height: 25.h,
                            width: 32.w,
                          ),
                        ),
                        SizedBox(height: 18.h),
                        CustomTextfield(
                          obsecureText: false,
                          hintText: "Expire Date",
                          hintTextPadingVertical: 12.h,
                          keyboardType: TextInputType.datetime,
                          hintTextColor: Colors.grey,
                        ),
                        SizedBox(height: 18.h),
                        CustomTextfield(
                          obsecureText: false,
                          hintText: "CVV",
                          hintTextPadingVertical: 12.h,
                          keyboardType: TextInputType.number,
                          hintTextColor: Colors.grey,
                          suffixWidget: Image.asset(
                            "assets/icons/help_icon.png",
                            height: 20.h,
                            width: 20.w,
                          ),
                        ),
                        SizedBox(height: 29.h),
                        Row(
                          children: [
                            Checkbox(
                              value: isDone,
                              activeColor: Colors.black,
                              onChanged: (value) {
                                setModalState(() {
                                  isDone = value;
                                });
                              },
                            ),
                            CustomText(
                              text: "Set as default payment method",
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                        SizedBox(height: 22.h),
                        CustomButton(
                          textButton: "ADD CARD",
                          fontSize: 14.sp,
                          buttonWidth: double.infinity,
                          buttonHeight: 48.h,
                          buttonColor: Color(0xffDB3022),
                          ButtonTextColor: Colors.white,
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}

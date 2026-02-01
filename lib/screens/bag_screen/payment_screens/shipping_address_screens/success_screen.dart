
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../widgets/custom_button.dart';
import '../../../../widgets/custom_text.dart';
import '../../../buttom_bar/buttom_bar.dart';

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                "assets/images/bags_pic.png",
                height: 213.h,
                width: 208.w,
              ),
            ),
            SizedBox(height: 49.h),
            Center(
              child: CustomText(
                text: "Success!",
                fontSize: 34.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 12.h),
            Center(
              child: CustomText(
                text:
                "Your order will be delivered soon\n"
                    "Thank you for choosing our app!",
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 163.h),
            CustomButton(
              textButton: "CONTINUE SHOPPING",
              fontSize: 14.sp,
              buttonHeight: 48.h,
              buttonWidth: double.infinity,
              ButtonTextColor: Colors.white,
              buttonColor: Color(0xffDB3022),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ButtomNavBar()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

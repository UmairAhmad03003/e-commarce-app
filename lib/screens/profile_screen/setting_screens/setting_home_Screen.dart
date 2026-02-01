
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';

import '../../../functions/password_chaning_sheet.dart';
import '../../../widgets/custom_appbar.dart';
import '../../../widgets/custom_text.dart';
import '../../../widgets/custom_textfield.dart';


class SettingHomeScreen extends StatefulWidget {
  const SettingHomeScreen({super.key});

  @override
  State<SettingHomeScreen> createState() => _SettingHomeScreenState();
}

class _SettingHomeScreenState extends State<SettingHomeScreen> {
  bool _isCheckSales = false;
  bool _isCheckNewArricals = false;
  bool _isCheckDeliveryStatusChanges = false;

  void _passwordChangeSheet() {
    showModalBottomSheet(

      isScrollControlled: true,
      context: context,
      clipBehavior: Clip.none,
      backgroundColor: Colors.white,
      builder: (context) {
        return PasswordChangingSheet(
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppbar(appBarActionIcon: Icons.search),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),
                  CustomText(
                    text: "Settings",
                    fontSize: 34.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  SizedBox(height: 23.h),
                  CustomText(
                    text: "Personal Information",
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: 21.h),
                  CustomTextfield(
                    obsecureText: false,
                    hintText: "Full name",
                    hintTextPadingVertical: 10.h,
                    keyboardType: TextInputType.emailAddress,
                    hintTextColor: Colors.grey,
                  ),
                  SizedBox(height: 24.h),
                  CustomTextfield(
                    obsecureText: false,
                    hintText: "Date of Birth",
                    hintTextPadingVertical: 10.h,
                    keyboardType: TextInputType.datetime,
                    hintTextColor: Colors.grey,
                  ),
                  SizedBox(height: 55.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: "Password",
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      InkWell(
                        onTap: () {
                          _passwordChangeSheet();
                        },
                        child: CustomText(
                          text: "Change",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600,
                          textColors: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 21.h),
                  CustomTextfield(
                    obsecureText: true,
                    hintText: "Password",
                    hintTextPadingVertical: 10.h,
                    hintTextColor: Colors.grey,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: 55.h),
                  CustomText(
                    text: "Notifications",
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 23.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: "Sales",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      FlutterSwitch(
                        height: 32.h,
                        width: 60.w,
                        toggleSize: 26.sp,
                        inactiveToggleColor: Colors.white,
                        activeToggleColor: Color(0xff2AA952),
                        inactiveColor: Colors.grey.shade100,
                        activeColor: Colors.grey.shade100,
                        value: _isCheckSales,
                        onToggle: (bool newValue) {
                          setState(() {
                            _isCheckSales = newValue;
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: "New arrivals",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      FlutterSwitch(
                        height: 32.h,
                        width: 60.w,
                        toggleSize: 26.sp,
                        inactiveToggleColor: Colors.white,
                        activeToggleColor: Color(0xff2AA952),
                        inactiveColor: Colors.grey.shade100,
                        activeColor: Colors.grey.shade100,
                        value: _isCheckNewArricals,
                        onToggle: (bool newValue) {
                          setState(() {
                            _isCheckNewArricals = newValue;
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: "Delivery status changes",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      FlutterSwitch(
                        height: 32.h,
                        width: 60.w,
                        toggleSize: 26.sp,
                        inactiveToggleColor: Colors.white,
                        activeToggleColor: Color(0xff2AA952),

                        inactiveColor: Colors.grey.shade100,
                        activeColor: Colors.grey.shade100,
                        value: _isCheckDeliveryStatusChanges,
                        onToggle: (bool newValue) {
                          setState(() {
                            _isCheckDeliveryStatusChanges = newValue;
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 50.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

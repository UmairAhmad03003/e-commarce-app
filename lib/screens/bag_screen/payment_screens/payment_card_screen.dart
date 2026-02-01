
import 'package:e_com_project/screens/bag_screen/payment_screens/shipping_address_screens/shipping_address_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../functions/add_card_sheet.dart';
import '../../../widgets/custom_appbar.dart';
import '../../../widgets/custom_floating_button.dart';
import '../../../widgets/custom_text.dart';
import '../../../widgets/reuse_debit_card_data.dart';

class PaymentCardScreen extends StatefulWidget {
  const PaymentCardScreen({super.key});

  @override
  State<PaymentCardScreen> createState() => _PaymentCardScreenState();
}

class _PaymentCardScreenState extends State<PaymentCardScreen> {
  bool isDone = false;

  void _addNewCard() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return AddCardSheet();
      },
    );
  }

  bool isChecked1 = false;
  bool isChecked2 = false;
  bool isChecked3 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: CustomFloatingButton(
        onTap: (){
          _addNewCard();
        },
      ),
      backgroundColor: Colors.grey.shade200,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppbar(appBarText: "Payment methods"),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 31.h),
                  CustomText(
                    text: "Your payment cards",
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
            ),
            SizedBox(height: 39.h),
            ReuseDebitCardData(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ShippingAddressHome(),
                  ),
                );
              },
              isChecked: isChecked1,
              onChangedCheckBox: (value) {
                setState(() {
                  isChecked1 = value;
                });
              },
              checkBoxText: "Use as default payment method",
            ),
            SizedBox(height: 39.h),
            ReuseDebitCardData(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ShippingAddressHome(),
                  ),
                );
              },
              isChecked: isChecked2,
              onChangedCheckBox: (value) {
                setState(() {
                  isChecked2 = value;
                });
              },
              checkBoxText: "Use as default payment method",
            ),
            SizedBox(height: 39.h),
            ReuseDebitCardData(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ShippingAddressHome(),
                  ),
                );
              },
              isChecked: isChecked3,
              onChangedCheckBox: (value) {
                setState(() {
                  isChecked3 = value;
                });
              },
              checkBoxText: "Use as default payment method",
            ),
            SizedBox(height: 39.h),
          ],
        ),
      ),
    );
  }
}

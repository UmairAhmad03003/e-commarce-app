import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class ReuseDebitCardData extends StatefulWidget {
  final String? checkBoxText;
  final Function(bool)? onChangedCheckBox;
  final bool? isChecked;
  final VoidCallback? onTap;

  const ReuseDebitCardData({
    super.key,
    this.checkBoxText,
    this.onChangedCheckBox,
    this.isChecked,
    this.onTap,
  });

  @override
  State<ReuseDebitCardData> createState() => _ReuseDebitCardDataState();
}

class _ReuseDebitCardDataState extends State<ReuseDebitCardData> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: widget.onTap,
          child: Image.asset(
            "assets/images/debit_card.png",
            height: 216.h,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 25.h),
        Row(
          children: [
            Checkbox(
              activeColor: Colors.black,
              value: widget.isChecked,
              onChanged: (value){
                setState(() {
                  widget.onChangedCheckBox!(value!);
                });
              },
            ),
            CustomText(
              text: widget.checkBoxText ?? "",
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ],
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_ratingbar.dart';
import 'custom_text.dart';

class ReuseRatingReviewRow extends StatefulWidget {
  final double? rating;
  final ValueChanged<double>? onRatingUpdate;
  final String? ratingReviewText;

  const ReuseRatingReviewRow({
    super.key,
    this.rating,
    this.onRatingUpdate,
    this.ratingReviewText,
  });

  @override
  State<ReuseRatingReviewRow> createState() => _ReuseRatingReviewRowState();
}

class _ReuseRatingReviewRowState extends State<ReuseRatingReviewRow> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomRatingbar(
          rating: widget.rating,
          onRatingUpdate: widget.onRatingUpdate,
        ),
        SizedBox(width: 10.w),
        Container(height: 8.h, width: 114.w, color: Colors.red),
        SizedBox(width: 23.w),
        CustomText(
          text: widget.ratingReviewText ?? "",
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
        ),
      ],
    );
  }
}

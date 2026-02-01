import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReuseRatingBar extends StatefulWidget {
  final double? rating;
  final ValueChanged<double>? onRatingUpdate;

  ReuseRatingBar({super.key, this.rating, this.onRatingUpdate});

  @override
  State<ReuseRatingBar> createState() => _ReuseRatingBarState();
}

class _ReuseRatingBarState extends State<ReuseRatingBar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: RatingBar.builder(
        itemCount: 5,
        unratedColor: Colors.grey.shade300,
        initialRating: widget.rating!,
        minRating: 1,
        itemSize: 14.w,
        direction: Axis.horizontal,
        allowHalfRating: false,
        itemBuilder: (context, index) {
          return Icon(Icons.star, color: Colors.amber);
        },
        onRatingUpdate: widget.onRatingUpdate!,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomRatingbar extends StatefulWidget {
  final double? rating;
  final ValueChanged<double>? onRatingUpdate;

  const CustomRatingbar({super.key, this.rating, this.onRatingUpdate});

  @override
  State<CustomRatingbar> createState() => _CustomRatingbarState();
}

class _CustomRatingbarState extends State<CustomRatingbar> {
  @override
  Widget build(BuildContext context) {
    return RatingBar.builder(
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
    );
  }
}

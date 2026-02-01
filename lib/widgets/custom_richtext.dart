import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomRichtext extends StatefulWidget {
  final String? titleText;
  final String? subTitleText;
  final Color? titleColor;
  final Color? subTitleColor;
  final double? titleFontSize;
  final double? subTitleFontSize;

  CustomRichtext({
    super.key,
    this.titleText,
    this.subTitleText,
    this.subTitleColor,
    this.titleColor,
    this.subTitleFontSize,
    this.titleFontSize,
  });

  @override
  State<CustomRichtext> createState() => _CustomRichtextState();
}

class _CustomRichtextState extends State<CustomRichtext> {
  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: widget.titleText ?? "",
            style: GoogleFonts.poppins(
              fontSize: widget.titleFontSize,
              fontWeight: FontWeight.w400,
              color: widget.titleColor,
            ),
          ),
          TextSpan(
            text: widget.subTitleText ?? "",
            style: GoogleFonts.poppins(
              fontSize: widget.subTitleFontSize,
              fontWeight: FontWeight.w500,
              color: widget.subTitleColor,
            ),
          ),
        ],
      ),
    );
  }
}

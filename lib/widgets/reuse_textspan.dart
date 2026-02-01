import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ReuseTextspan extends StatefulWidget {
  final String? itemColor;
  final String? itemSize;

  const ReuseTextspan({super.key, this.itemColor, this.itemSize});

  @override
  State<ReuseTextspan> createState() => _ReuseTextspanState();
}

class _ReuseTextspanState extends State<ReuseTextspan> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "color: ",
                style: GoogleFonts.poppins(color: Colors.grey),
              ),
              TextSpan(
                text: widget.itemColor ?? "",
                style: TextStyle(color: Colors.black),
              ),
            ],
          ),
        ),
        SizedBox(width: 19.w),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "Size: ",
                style: GoogleFonts.poppins(color: Colors.grey),
              ),
              TextSpan(
                text: widget.itemSize ?? "",
                style: TextStyle(color: Colors.black),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

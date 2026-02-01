import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatefulWidget {
  final String? text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? textColors;
  final TextDecoration? textDecoration;

  const CustomText({
    super.key,
    this.text,
    this.fontSize,
    this.fontWeight,
    this.textColors,
    this.textDecoration,
  });

  @override
  State<CustomText> createState() => _CustomTextState();
}

class _CustomTextState extends State<CustomText> {
  @override
  Widget build(BuildContext context) {
    return Text(
      widget.text!,
      style: GoogleFonts.poppins(
        fontSize: widget.fontSize,
        fontWeight: widget.fontWeight,
        color: widget.textColors,
        decoration: widget.textDecoration,
      ),
    );
  }
}

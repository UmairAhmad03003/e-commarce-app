import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CustomAppbar extends StatefulWidget {
  final String? appBarText;
  final IconData? appBarActionIcon;
  final double? toolBarHeight;

  CustomAppbar({
    super.key,
    this.appBarText,
    this.appBarActionIcon,
    this.toolBarHeight,
  });

  @override
  State<CustomAppbar> createState() => _CustomAppbarState();
}

class _CustomAppbarState extends State<CustomAppbar> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: Icon(Icons.arrow_back_ios_new),
      ),
      backgroundColor: Colors.white,
      centerTitle: true,
      toolbarHeight: widget.toolBarHeight,
      title: CustomText(
        text: widget.appBarText ?? "",
        fontSize: 18.sp,
        fontWeight: FontWeight.w500,
      ),
      actions: [
        IconButton(onPressed: () {}, icon: Icon(widget.appBarActionIcon)),
      ],
    );
  }
}

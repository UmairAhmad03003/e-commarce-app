import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_cart_button.dart';

class CustomFavButton extends StatefulWidget {
  VoidCallback? cartOnTap;
  VoidCallback? favoriteOnTap;
  bool? isFavorite;
  bool? isCart;

  CustomFavButton({
    super.key,
    this.isCart,
    this.isFavorite,
    this.cartOnTap,
    this.favoriteOnTap,
  });

  @override
  State<CustomFavButton> createState() => _CustomFavButtonState();
}

class _CustomFavButtonState extends State<CustomFavButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomCartButton(
            buttonHeight: 40.h,
            buttonWidth: 138.w,
            buttonText: "Size",
            borderColor: widget.isCart! ? Color(0xffF01F0E) : Colors.black,
            buttonOnTap: widget.cartOnTap,
          ),
          CustomCartButton(
            buttonHeight: 40.h,
            buttonWidth: 138.w,
            buttonText: "Black",
            borderColor: widget.isCart! ? Colors.black : Color(0xffF01F0E),
            buttonOnTap: widget.cartOnTap,
          ),
          GestureDetector(
            onTap: widget.favoriteOnTap,
            child: Container(
              height: 36.h,
              width: 36.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 4.r,
                    spreadRadius: 0.r,
                    offset: Offset(0.w, 4.h),
                  ),
                ],
              ),
              child: Center(
                child: Image.asset(
                  widget.isFavorite!
                      ? "assets/icons/selected_fav_icon.png"
                      : "assets/icons/fav_icon.png.png",
                  height: 24.h,
                  width: 24.w,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

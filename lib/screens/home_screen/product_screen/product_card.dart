import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../functions/addfavorite_buttomsheet.dart';
import '../../../widgets/custom_appbar.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_carousel_slider.dart';
import '../../../widgets/custom_fav_button.dart';
import '../../../widgets/custom_list_container.dart';
import '../../../widgets/custom_text.dart';
import '../../../widgets/reuse_divider_text.dart';
import '../../../widgets/reuse_ratingbar.dart';
import '../rating&review_screen/clint_rating_home_screen.dart';

class ProductCard extends StatefulWidget {
  final product;

  const ProductCard({super.key, this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  List<String> listOfSelectedSizes = [];

  void _addToFavorite() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return AddfavoriteButtomsheet(
          listOfSelectSize: listOfSelectSize,
          listOfSelectedSizes: listOfSelectedSizes,
        );
      },
    );
  }

  String selectedValue1 = "Size"; // default value

  String selectedValue2 = "Color"; // default value

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ResuseCarouselSlider(image: widget.product["images"]),
        SizedBox(height: 12.h),

        SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: PopupMenuButton<String>(
                    onSelected: (String value) {
                      setState(() {
                        selectedValue1 = value;
                      });
                    },
                    itemBuilder: (BuildContext context) {
                      return (widget.product["Sizes"] as List<dynamic>).map((
                        choiceValue,
                      ) {
                        return PopupMenuItem<String>(
                          value: choiceValue.toString(),
                          child: Text(choiceValue.toString()),
                        );
                      }).toList();
                    },
                    child: Container(
                      height: 40.h,
                      width: 140.w,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.blue),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(selectedValue1, style: TextStyle(fontSize: 18)),
                          Icon(Icons.arrow_drop_down),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: PopupMenuButton<String>(
                    onSelected: (String value) {
                      setState(() {
                        selectedValue2 = value;
                      });
                    },
                    itemBuilder: (BuildContext context) {
                      return (widget.product["Colors"] as List<dynamic>).map((
                        choiceValue,
                      ) {
                        return PopupMenuItem<String>(
                          value: choiceValue.toString(),
                          child: Text(choiceValue.toString()),
                        );
                      }).toList();
                    },
                    child: Container(
                      height: 40.h,
                      width: 140.w,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.blue),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(selectedValue2, style: TextStyle(fontSize: 18)),
                          Icon(Icons.arrow_drop_down),
                        ],
                      ),
                    ),
                  ),
                ),
                // Expanded(child: CustomFavButton(
                //   isCart: false,
                //   isFavorite: false,
                // )),
              ],
            ),
          ),
        ),

        SizedBox(height: 22.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                text: widget.product["title"],
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
              ),
              CustomText(
                text: widget.product["price"],
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: CustomText(
            text: widget.product["category"],
            fontSize: 11.sp,
            fontWeight: FontWeight.w400,
            textColors: Colors.grey,
          ),
        ),
        SizedBox(height: 8.h),
        ReuseRatingBar(
          rating: _rating,
          onRatingUpdate: (rating) {
            setState(() {
              _rating = rating;
            });
          },
        ),
        SizedBox(height: 16.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: CustomText(
            text: widget.product["description"],
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            textColors: Colors.grey,
          ),
        ),
        SizedBox(height: 15.h),
        Divider(thickness: 0.4.h, color: Color(0xff9B9B9B)),
        ReuseDividerText(
          text: "Reviews",
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => RatingReviewHomeScreen()),
            );
          },
        ),
        Divider(thickness: 0.4.h, color: Color(0xff9B9B9B)),
        ReuseDividerText(text: "Support"),
        Divider(thickness: 0.4.h, color: Color(0xff9B9B9B)),
        SizedBox(height: 24.h),
        Container(
          height: 112.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade300,
                spreadRadius: 0.r,
                blurRadius: 8.r,
                offset: Offset(0.w, 4.h),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                SizedBox(height: 20.h),
                CustomButton(
                  textButton: "ADD TO CART",
                  buttonColor: Colors.red,
                  ButtonTextColor: Colors.white,
                  buttonHeight: 48.h,
                  fontSize: 14.sp,
                  onTap: () {
                    setState(() {
                      _addToCart();
                    });
                  },
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                text: "You can also like this",
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
              CustomText(
                text: "Y12 items",
                fontSize: 11.sp,
                fontWeight: FontWeight.w400,
                textColors: Colors.grey,
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h),
        // list of Products...
        SizedBox(
          height: 300.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: listOfProducts.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: CustomListContainer(
                  listImage: listOfProducts[index]["image"],
                  bannerColor: listOfProducts[index]["bannerColor"],
                  bannerText: listOfProducts[index]["bannerText"],
                  itemName: listOfProducts[index]["name"],
                  itemSubName: listOfProducts[index]["subName"],
                  oldPrice: listOfProducts[index]["oldPrice"],
                  newPrice: listOfProducts[index]["newPrice"],
                  newPriceColor: listOfProducts[index]["newPriceColor"],
                  textDecoration: listOfProducts[index]["textDecoration"],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  double _rating = 0;
  List<Map<String, dynamic>> listOfSelectSize = [
    {"size": "XS", "isSelected": false},
    {"size": "S", "isSelected": false},
    {"size": "M", "isSelected": false},
    {"size": "L", "isSelected": false},
    {"size": "XL", "isSelected": false},
  ];
  List<Map<String, dynamic>> listOfProducts = [
    {
      "image": "assets/images/product_pic_1.png",
      "newPrice": "12\$",
      "newPriceColor": Color(0xffDB3022),
      "oldPrice": "15\$",
      "name": "Dorothy Perkins",
      "subName": "Evening Dress",
      "bannerText": "-20% ",
      "bannerColor": Color(0xffDB3022),
      "oldPriceColor": Colors.grey,
      "textDecoration": TextDecoration.lineThrough,
    },
    {
      "image": "assets/images/product_pic_2.png",
      "newPrice": "12\$",
      "newPriceColor": Colors.black,
      "name": "Sitlly",
      "subName": "Sport Dress",
      "bannerText": "New",
      "bannerColor": Colors.black,
    },
    {
      "image": "assets/images/product_pic_3.png",
      "newPrice": "12\$",
      "name": "Dorothy Perkins",
      "subName": "Evening Dress",
      "bannerText": "New",
      "bannerColor": Colors.black,
      "newPriceColor": Colors.black,
    },
    {
      "image": "assets/images/product_pic_4.png",
      "newPrice": "12\$",
      "newPriceColor": Color(0xffDB3022),
      "name": "Sitlly",
      "subName": "Sport Dress",
      "bannerText": "-20% ",
      "bannerColor": Color(0xffDB3022),
      "oldPriceColor": Colors.grey,
      "textDecoration": TextDecoration.lineThrough,
    },
  ];

  _addToCart() {
    String docID = FirebaseFirestore.instance.collection("cart").doc().id;
    FirebaseFirestore.instance
        .collection("cart")
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection("Items")
        .doc(docID)
        .set({
          "itemID": docID,
          "product": widget.product["docID"],
          "size": selectedValue1,
          "color": selectedValue2,
          "images": widget.product["images"][0],
          "price": widget.product["price"],
        });
  }
}

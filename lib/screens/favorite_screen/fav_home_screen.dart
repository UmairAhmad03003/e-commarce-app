
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../widgets/custom_catalog_appbar.dart';
import '../../widgets/custom_fav_item_gridview.dart';

class FavHomeScreen extends StatefulWidget {
  const FavHomeScreen({super.key});

  @override
  State<FavHomeScreen> createState() => _FavHomeScreenState();
}

class _FavHomeScreenState extends State<FavHomeScreen> {
  List<Map<String, dynamic>> listOfFavItems = [
    {
      "itemImage": "assets/images/fav_t_Shirt.png",
      "brandName": "LIME",
      "itemName": "Shirt",
      "bannerText": "",
      "bannerColor": Colors.transparent,
      "bannerTextColor": Colors.transparent,
      "price": "5\$",
      "newPrice": "",
      "itemColor": "blue",
      "itemSize": "L",
      "textDecoration": TextDecoration.none,
    },
    {
      "itemImage": "assets/images/fav_t_shirt2.png",
      "brandName": "Mango",
      "itemName": "Longsleeve Violeta",
      "bannerText": "",
      "bannerColor": Colors.transparent,
      "bannerTextColor": Colors.transparent,
      "price": "10\$",
      "newPrice": "",
      "itemColor": "orange",
      "itemSize": "S",
      "textDecoration": TextDecoration.none,
    },
    {
      "itemImage": "assets/images/fav_shirt.png",
      "brandName": "Oliver",
      "itemName": "T-Shirt",
      "bannerText": "",
      "bannerColor": Colors.transparent,
      "bannerTextColor": Colors.transparent,
      "price": "20\$",
      "newPrice": "",
      "itemColor": "grey",
      "itemSize": "S",
      "textDecoration": TextDecoration.none,
    },
    {
      "itemImage": "assets/images/fav_shirt2.png",
      "brandName": "&Berries",
      "itemName": "Shirt",
      "bannerText": "-30%",
      "bannerColor": Colors.red,
      "bannerTextColor": Colors.white,
      "price": "50\$",
      "newPrice": "\$99",
      "itemColor": "black",
      "itemSize": "L",
      "textDecoration": TextDecoration.lineThrough,
    },
    {
      "itemImage": "assets/images/fav_t_Shirt.png",
      "brandName": "LIME",
      "itemName": "T-Shirt",
      "bannerText": "",
      "bannerColor": Colors.transparent,
      "bannerTextColor": Colors.transparent,
      "price": "5\$",
      "newPrice": "",
      "itemColor": "yellow",
      "itemSize": "X",
      "textDecoration": TextDecoration.none,
    },
    {
      "itemImage": "assets/images/fav_t_shirt2.png",
      "brandName": "Berries",
      "itemName": "Longsleeve Violeta",
      "bannerText": "-30%",
      "bannerColor": Colors.red,
      "bannerTextColor": Colors.white,
      "price": "77\$",
      "newPrice": "\$99",
      "itemColor": "pink",
      "itemSize": "S",
      "textDecoration": TextDecoration.lineThrough,
    },
  ];
  double _rating = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: Icon(Icons.search),
          ),
        ],
      ),
      backgroundColor: Color(0xffF9F9F9),
      body: Column(
        children: [
          Container(
            height: 100.h,
            color: Colors.white,
            child: CustomCatalogAppBar(),
          ),
          Expanded(
            child: GridView.builder(
              scrollDirection: Axis.vertical,
              itemCount: listOfFavItems.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.60,
                mainAxisSpacing: 19.h,
              ),
              itemBuilder: (context, index) {
                return CustomFavItemGridview(
                  itemImage: listOfFavItems[index]["itemImage"],
                  bannerColor: listOfFavItems[index]["bannerColor"],
                  bannerText: listOfFavItems[index]["bannerText"],
                  bannerTextColor: listOfFavItems[index]["bannerTextColor"],
                  rating: _rating,
                  updateRatingOnTap: (rating) {
                    setState(() {
                      _rating = rating;
                    });
                  },
                  ratingCountText: "(${_rating.toStringAsFixed(0)})",
                  brandName: listOfFavItems[index]["brandName"],
                  itemName: listOfFavItems[index]["itemName"],
                  itemColor: listOfFavItems[index]["itemColor"],
                  itemSize: listOfFavItems[index]["itemSize"],
                  price: listOfFavItems[index]["price"],
                  newPrice: listOfFavItems[index]["newPrice"],
                  textDecoration: listOfFavItems[index]["textDecoration"],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

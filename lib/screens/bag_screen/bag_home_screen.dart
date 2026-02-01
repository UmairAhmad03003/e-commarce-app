import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../functions/promo_code_sheet.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_promocode_textfield.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/reuse_add_remove_button.dart';
import '../../widgets/reuse_text_row.dart';
import '../../widgets/reuse_textspan.dart';
import 'checkout_screen.dart';

class BagHomeScreen extends StatefulWidget {
  const BagHomeScreen({super.key});

  @override
  State<BagHomeScreen> createState() => _BagHomeScreenState();
}

class _BagHomeScreenState extends State<BagHomeScreen> {
  List<Map<String, dynamic>> listOfBagItems = [
    {
      "itemImage": "assets/images/pullover_image.png",
      "itemName": "Pullover",
      "itemColor": "blue",
      "itemSize": "L",
      "itemPrice": "51\$",
      "itemQuantity": 1,
    },
    {
      "itemImage": "assets/images/pullover_image.png",
      "itemName": "Pullover",
      "itemColor": "blue",
      "itemSize": "L",
      "itemPrice": "51\$",
      "itemQuantity": 1,
    },
    {
      "itemImage": "assets/images/pullover_image.png",
      "itemName": "Pullover",
      "itemColor": "blue",
      "itemSize": "L",
      "itemPrice": "51\$",
      "itemQuantity": 1,
    },
  ];
  List<Map<String, dynamic>> listOfPromoCodes = [
    {
      "offerDp": "assets/images/persnol_offer_pic.png",
      "offerPercentText": "10",
      "offerPercentLogo": "%",
      "offerNews": "off",
      "offerName": "Persnol Offer",
      "offerCode": "mypromocode2020",
    },
    {
      "offerDp": "assets/images/summer_sale_dp.png",
      "offerPercentText": "15",
      "offerPercentLogo": "%",
      "offerNews": "off",
      "offerName": "Summer Sale",
      "offerCode": "summer2020",
    },
    {
      "offerDp": "assets/images/persnol_offer_dp.png",
      "offerPercentText": "22",
      "offerPercentLogo": "%",
      "offerNews": "off",
      "offerName": "Persnol Offer",
      "offerCode": "mypromocode2020",
    },
    {
      "offerDp": "assets/images/persnol_offer_pic.png",
      "offerPercentText": "14",
      "offerPercentLogo": "%",
      "offerNews": "off",
      "offerName": "Summer Sale",
      "offerCode": "summer2020",
    },
    {
      "offerDp": "assets/images/summer_sale_dp.png",
      "offerPercentText": "33",
      "offerPercentLogo": "%",
      "offerNews": "off",
      "offerName": "Persnol Offer",
      "offerCode": "mypromocode2020",
    },
    {
      "offerDp": "assets/images/persnol_offer_dp.png",
      "offerPercentText": "55",
      "offerPercentLogo": "%",
      "offerNews": "off",
      "offerName": "Summer Sale",
      "offerCode": "summer2020",
    },
  ];

  //item count addition++.....
  void _addBagItem(int index) {
    setState(() {
      listOfBagItems[index]["itemQuantity"]++;
    });
  }

  //item count removing--.....
  void _removeBagItem(int index) {
    if (listOfBagItems[index]["itemQuantity"] > 0) {
      setState(() {
        listOfBagItems[index]["itemQuantity"]--;
      });
    }
  }

  //promo code sheet...

  void _promoCodeSheet() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return PromoCodeSheet(listOfPromoCode: listOfPromoCodes);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF9F9F9),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          clipBehavior: Clip.none,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 55.h),
              Align(
                alignment: Alignment.bottomRight,
                child: Icon(Icons.search),
              ),
              SizedBox(height: 30.h),
              CustomText(
                text: "My Bag",
                fontSize: 34.sp,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: 10.h),
              //list of BagItems adding and removing items...
              SizedBox(
                height: 400.h,
                child: ListView.builder(
                  clipBehavior: Clip.none,
                  itemCount: listOfCartOrderItems.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 24.h),
                      child: Container(
                        height: 150.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.r),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade300,
                              blurRadius: 25.r,
                              spreadRadius: 0.r,
                              offset: Offset(0.w, 1.h),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            CachedNetworkImage(
                              imageUrl:
                              listOfCartOrderItems[index]["images"],
                              height: 104.h,
                              width: 104.w,
                              fit: BoxFit.cover,
                              errorWidget: (context, url, error) {
                                return Icon(Icons.error_outline);
                              },
                              placeholder: (context, url) {
                                return CircularProgressIndicator();
                              },
                            ),
                            SizedBox(width: 11.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 5.h),
                                CustomText(
                                  text: listOfBagItems[index]["itemName"],
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                                Wrap(
                                  spacing: 19.w,
                                  children: [
                                    ReuseTextspan(
                                      itemColor:
                                      listOfCartOrderItems[index]["color"],
                                      itemSize:
                                      listOfCartOrderItems[index]["size"],
                                    ),
                                  ],
                                ),
                                SizedBox(height: 7.h),
                                ReuseAddRemoveButton(
                                  removeBagItemOnTap: () {
                                    _removeBagItem(index);
                                  },
                                  addBagItemOnTap: () {
                                    _addBagItem(index);
                                  },
                                  itemQauntity:
                                  "${listOfBagItems[index]["itemQuantity"]}",
                                ),
                              ],
                            ),
                            Spacer(),
                            Column(
                              children: [
                                SizedBox(height: 8.h),
                                Icon(Icons.more_vert, color: Colors.grey),
                                SizedBox(height: 30.h),
                                CustomText(
                                  text: listOfCartOrderItems[index]["price"],
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ),
                            SizedBox(width: 11.w),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 24.h),
              CustomPromocodeTextfield(
                onTap: () {
                  _promoCodeSheet();
                },
              ),
              SizedBox(height: 24.h),
              ReuseTextRow(
                leftSideText: "Total amount:",
                rigthSideText: "124\$",
              ),
              SizedBox(height: 24.h),
              CustomButton(
                textButton: "CHECK OUT",
                fontSize: 14.sp,
                buttonHeight: 48.h,
                buttonWidth: double.infinity,
                buttonColor: Color(0xffDB3022),
                ButtonTextColor: Colors.white,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CheckoutScreen()),
                  );
                },
              ),
              // SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    _getCartOrderItems();
    super.initState();
  }

  List<DocumentSnapshot> listOfCartOrderItems = [];

  Future<void> _getCartOrderItems() async {
    await FirebaseFirestore.instance
        .collection("cart")
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection("Items")
        .snapshots()
        .listen((QuerySnapshot snapShot) {
      listOfCartOrderItems.clear();
      snapShot.docs.forEach((newValue) {
        listOfCartOrderItems.add(newValue);
        setState(() {});
      });
    });
  }
}

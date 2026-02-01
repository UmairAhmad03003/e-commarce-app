import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../widgets/custom_appbar.dart';
import '../../../widgets/custom_catalog_appbar.dart';
import '../../../widgets/custom_list_container.dart';
import '../../../widgets/custom_text.dart';
import '../filtter_screens/filtter_list_screen.dart';


class CatalogSecondScreen extends StatefulWidget {
  const CatalogSecondScreen({super.key});

  @override
  State<CatalogSecondScreen> createState() => _CatalogSecondScreenState();
}

class _CatalogSecondScreenState extends State<CatalogSecondScreen> {
  List<Map<String, dynamic>> listOfFirstContainer = [
    {
      "image": "assets/images/blouse_pic2.png",
      "name": "Mango",
      "subName": "T-Shirt SPANISH",
      "newPrice": "12\$",
    },
    {
      "image": "assets/images/t_shirt_pic2.png",
      "name": "Dorothy Perkins",
      "subName": "Blouse",
      "newPrice": "12\$",
      "oldPrice": "15\$",
      "bannerText": "-20%",
      "bannerColor": Color(0xffDB3022),
      "newPriceColor": Color(0xffDB3022),
      "textDecoration": TextDecoration.lineThrough,
    },
    {
      "image": "assets/images/blouse_pic2.png",
      "name": "Mango",
      "subName": "T-Shirt SPANISH",
      "newPrice": "12\$",
    },
    {
      "image": "assets/images/t_shirt_pic2.png",
      "name": "Mango",
      "subName": "Blouse",
      "newPrice": "12\$",
      "oldPrice": "15\$",
      "bannerText": "-20%",
      "bannerColor": Color(0xffDB3022),
      "newPriceColor": Color(0xffDB3022),
      "textDecoration": TextDecoration.lineThrough,
    },
  ];
  List<Map<String, dynamic>> listOfSecondContainer = [
    {
      "image": "assets/images/blouse_pic2.png",
      "name": "Mango",
      "subName": "T-Shirt SPANISH",
      "newPrice": "12\$",
    },
    {
      "image": "assets/images/t_shirt_pic2.png",
      "name": "Dorothy Perkins",
      "subName": "Blouse",
      "newPrice": "12\$",
      "oldPrice": "15\$",
      "bannerText": "-20%",
      "bannerColor": Color(0xffDB3022),
      "newPriceColor": Color(0xffDB3022),
      "textDecoration": TextDecoration.lineThrough,
    },
    {
      "image": "assets/images/blouse_pic2.png",
      "name": "Mango",
      "subName": "T-Shirt SPANISH",
      "newPrice": "12\$",
    },
    {
      "image": "assets/images/t_shirt_pic2.png",
      "name": "Mango",
      "subName": "Blouse",
      "newPrice": "12\$",
      "oldPrice": "15\$",
      "bannerText": "-20%",
      "bannerColor": Color(0xffDB3022),
      "newPriceColor": Color(0xffDB3022),
      "textDecoration": TextDecoration.lineThrough,
    },
  ];
  List<String> listOfSheetText = [
    "Popular",
    "Newest",
    "Customer review",
    "Price: lowest to high",
    "Price: highest to low",
  ];

  int selectIndex = 0;

  void _priceListSheet(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          builder: (context, scrollController) {
            return Container(
              height: 352.h,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(34.r),
                  topRight: Radius.circular(34.r),
                ),
                color: Colors.white,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 14.h),
                    Center(
                      child: Container(
                        height: 6.h,
                        width: 60.w,
                        decoration: BoxDecoration(
                          color: Color(0xff9B9B9B),
                          borderRadius: BorderRadius.circular(3.r),
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Center(
                      child: CustomText(
                        text: "Sort by",
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 33.h),
                    SizedBox(
                      height: 352.h,
                      child: StatefulBuilder(
                        builder: (
                            BuildContext context,
                            StateSetter setModalState,
                            ) {
                          return ListView.builder(
                            itemCount: listOfSheetText.length,
                            controller: scrollController,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  setModalState(() {
                                    selectIndex = index;
                                  });
                                },
                                child: Container(
                                  height: 55.h,
                                  width: double.infinity,
                                  color:
                                  selectIndex == index
                                      ? Color(0xffDB3022)
                                      : Colors.transparent,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16.w,
                                    ),
                                    child: Row(
                                      children: [
                                        CustomText(
                                          textColors:
                                          selectIndex == index
                                              ? Colors.white
                                              : Colors.black,
                                          text: listOfSheetText[index],
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10.h),
            Container(
              height: 250.h,
              width: double.infinity,
              color: Colors.white,
              child: Column(
                children: [
                  CustomAppbar(
                    appBarActionIcon: Icons.search,
                    appBarText: "Women’s tops",
                  ),
                  SizedBox(height: 10.h),
                  CustomCatalogAppBar(
                    filterIconOnTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FiltersListScreen(),
                        ),
                      );
                    },
                    viewIconOnTap: () {
                      _priceListSheet(context);
                    },
                    priceTextOnTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CatalogSecondScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h,),
            SizedBox(
              height: 300.h,
              child: ListView.builder(
                itemCount: listOfFirstContainer.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: CustomListContainer(
                      newPrice: listOfFirstContainer[index]["newPrice"] ?? "",
                      listImage: listOfFirstContainer[index]["image"],
                      newPriceColor:
                      listOfFirstContainer[index]["newPriceColor"],
                      bannerColor: listOfFirstContainer[index]["bannerColor"],
                      oldPrice: listOfFirstContainer[index]["oldPrice"] ?? "",
                      bannerText:
                      listOfFirstContainer[index]["bannerText"] ?? "",
                      textDecoration:
                      listOfFirstContainer[index]["textDecoration"],
                      itemName: listOfFirstContainer[index]["name"] ?? "",
                      itemSubName: listOfFirstContainer[index]["subName"] ?? "",
                    ),
                  );
                },
              ),
            ),

            SizedBox(
              height: 300.h,
              child: ListView.builder(
                itemCount: listOfSecondContainer.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: CustomListContainer(
                      newPrice: listOfSecondContainer[index]["newPrice"] ?? "",
                      listImage: listOfSecondContainer[index]["image"],
                      bannerText:
                      listOfSecondContainer[index]["bannerText"] ?? "",
                      oldPrice: listOfSecondContainer[index]["oldPrice"] ?? "",
                      bannerColor: listOfSecondContainer[index]["bannerColor"],
                      newPriceColor:
                      listOfSecondContainer[index]["newPriceColor"],
                      textDecoration:
                      listOfSecondContainer[index]["textDecoration"],
                      itemName: listOfSecondContainer[index]["name"] ?? "",
                      itemSubName:
                      listOfSecondContainer[index]["subName"] ?? "",
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

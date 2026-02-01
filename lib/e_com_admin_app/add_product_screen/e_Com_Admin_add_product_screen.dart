import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:e_com_project/services/upload_image_file.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class EComAdminAddProductScreen extends StatefulWidget {
  const EComAdminAddProductScreen({super.key});

  @override
  State<EComAdminAddProductScreen> createState() =>
      _EComAdminAddProductScreenState();
}

class _EComAdminAddProductScreenState extends State<EComAdminAddProductScreen> {
  TextEditingController tiTleController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController colorsController = TextEditingController();
  TextEditingController sizesController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  bool isLoading = false;

  final ImagePicker _imagePicker = ImagePicker();

  List<File> image = [];

  Future<void> _getImage() async {
    List<XFile>? pickedImages = await _imagePicker.pickMultiImage();
    if (pickedImages.isNotEmpty) {
      setState(() {
        for (var item in pickedImages) {
          image.add(File(item.path.toString()));
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Add Product"),
        centerTitle: true,
        toolbarHeight: 60.h,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_outlined),
        ),
      ),
      body: SingleChildScrollView(
        clipBehavior: Clip.none,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30.h),
              InkWell(
                onTap: () {
                  _getImage();
                },
                child: Container(
                  height: 150.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    color: Color(0xffF4F4F4),
                  ),
                  child: Center(child: Text("Add Image")),
                ),
              ),
              SizedBox(height: 30.h),
              image.isNotEmpty
                  ? SizedBox(
                    height: 100.h,
                    child: ListView.builder(
                      itemCount: image.length,
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: EdgeInsets.only(right: 10.w),
                          height: 75.h,
                          width: 75.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            color: Colors.red,
                          ),
                          child: Center(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12.r),
                              child: Image.file(
                                image[index],
                                height: 75.h,
                                width: 75.w,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  )
                  : SizedBox(),
              SizedBox(height: 20.h),
              CustomTextfield(
                lebalEmail: "Title",
                hintText: "Title",
                hintTextColor: Color(0xff9B9B9B),
                suffixIcon: null,
                controller: tiTleController,
                obsecureText: false,
                hintTextPadingVertical: 3.h,
              ),
              SizedBox(height: 20.h),
              CustomTextfield(
                lebalEmail: "Price",
                hintText: "Price",
                hintTextColor: Color(0xff9B9B9B),
                suffixIcon: null,
                controller: priceController,
                obsecureText: false,
                hintTextPadingVertical: 3.h,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 20.h),
              CustomTextfield(
                lebalEmail: "Description",
                hintText: "Description",
                hintTextColor: Color(0xff9B9B9B),
                suffixIcon: null,
                controller: descriptionController,
                obsecureText: false,
                hintTextPadingVertical: 3.h,
              ),
              SizedBox(height: 20.h),
              CustomTextfield(
                lebalEmail: "Colors",
                hintText: "Colors",
                hintTextColor: Color(0xff9B9B9B),
                suffixIcon: null,
                controller: colorsController,
                obsecureText: false,
                hintTextPadingVertical: 3.h,
                suffixWidget: IconButton(
                  onPressed: () {
                    setState(() {
                      print(productColors);
                      productColors.add(colorsController.text);
                      colorsController.clear();
                    });
                  },
                  icon: Icon(Icons.add),
                ),
              ),
              SizedBox(height: 20.h),
              CustomTextfield(
                lebalEmail: "Sizes",
                hintText: "Sizes",
                hintTextColor: Color(0xff9B9B9B),
                suffixIcon: null,
                controller: sizesController,
                obsecureText: false,
                hintTextPadingVertical: 3.h,
                suffixWidget: IconButton(
                  onPressed: () {
                    setState(() {
                      productSizes.add(sizesController.text);
                      print(productColors);
                      sizesController.clear();
                    });
                  },
                  icon: Icon(Icons.add),
                ),
              ),
              SizedBox(height: 20.h),
              CustomTextfield(
                lebalEmail: "Category",
                hintText: "Category",
                hintTextColor: Color(0xff9B9B9B),
                suffixIcon: null,
                controller: categoryController,
                obsecureText: false,
                hintTextPadingVertical: 3.h,
              ),
              SizedBox(height: 30.h),
              CustomButton(
                textButton: 'SAVE ADDRESS',
                onTap: () {
                  _uploadProduct();
                },
                buttonHeight: 50,
                isLoading: isLoading,
                buttonWidth: double.infinity,
                buttonColor: Color(0xffDB3022),
                fontSize: 14.sp,
                ButtonTextColor: Colors.white,
              ),
              SizedBox(height: 70.h),
            ],
          ),
        ),
      ),
    );
  }

  _uploadProduct() async {
    setState(() {
      isLoading = true;
    });
    List uploadedImage = [];
    for (var item in image) {
      String uploadURL = await UploadImage().uploadImageToImgbb(item.path);
      uploadedImage.add(uploadURL);
      setState(() {});
    }

    String docID = FirebaseFirestore.instance.collection("images").doc().id;

    FirebaseFirestore.instance.collection("products").doc(docID).set({
      "images": uploadedImage,
      "title": tiTleController.text,
      "price": priceController.text,
      "description": descriptionController.text,
      "Sizes": productSizes,
      "Colors": productColors,
      "category": categoryController.text,
      "docID": docID,
      "rating": 0.0,
    });
    tiTleController.clear();
    priceController.clear();
    descriptionController.clear();
    colorsController.clear();
    sizesController.clear();
    categoryController.clear();
    image.clear();
    productSizes.clear();
    productColors.clear();
    setState(() {
      isLoading = false;
    });
  }

  List productSizes = [];
  List productColors = [];
}

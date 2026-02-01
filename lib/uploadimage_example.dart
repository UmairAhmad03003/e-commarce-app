import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_com_project/services/upload_image_file.dart';
import 'package:e_com_project/widgets/custom_button.dart';
import 'package:e_com_project/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class UploadImageExample extends StatefulWidget {
  const UploadImageExample({super.key});

  @override
  State<UploadImageExample> createState() => _UploadImageExampleState();
}

class _UploadImageExampleState extends State<UploadImageExample> {
  TextEditingController titleController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController supportEmailController = TextEditingController();
  TextEditingController onSaleController = TextEditingController();
  TextEditingController categoryController = TextEditingController();

  final ImagePicker _imagePicker = ImagePicker();
  List<File>? listOfImage = [];

  Future<void> _getImageFromGallery() async {
    List<XFile>? pickedImages = await _imagePicker.pickMultiImage();
    if (pickedImages != null) {
      setState(() {
        for (var multiImages in pickedImages) {
          listOfImage?.add(File(multiImages.path.toString()));
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          clipBehavior: Clip.none,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 100.h),
              InkWell(
                onTap: () {
                  setState(() {
                    _getImageFromGallery();
                  });
                },
                child: Container(
                  height: 150.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: Colors.blue,
                  ),
                  child: Center(
                    child: Text(
                      "Add Image",
                      style: GoogleFonts.poppins(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              listOfImage!.isNotEmpty
                  ? SizedBox(
                    height: 75.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: listOfImage?.length,
                      itemBuilder: (context, i) {
                        return Container(
                          margin: EdgeInsets.only(right: 10.w),
                          height: 75.h,
                          width: 75.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.r),
                            color: Colors.blue,
                          ),
                          child: Center(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(15.r),
                              child: Image.file(
                                listOfImage![i],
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
              SizedBox(height: 30.h),
              CustomTextfield(
                obsecureText: false,
                hintText: "Title",
                keyboardType: TextInputType.text,
                lebalEmail: "Title",
                controller: titleController,
              ),
              SizedBox(height: 20.h),
              CustomTextfield(
                obsecureText: false,
                hintText: "Price",
                keyboardType: TextInputType.text,
                lebalEmail: "Price",
                controller: priceController,
              ),
              SizedBox(height: 20.h),
              CustomTextfield(
                obsecureText: false,
                hintText: "Description",
                keyboardType: TextInputType.text,
                lebalEmail: "Description",
                controller: descriptionController,
              ),
              SizedBox(height: 20.h),
              CustomTextfield(
                obsecureText: false,
                hintText: "Support email",
                keyboardType: TextInputType.text,
                lebalEmail: "Support email",
                controller: supportEmailController,
              ),
              SizedBox(height: 20.h),
              CustomTextfield(
                obsecureText: false,
                hintText: "On Sale",
                keyboardType: TextInputType.text,
                lebalEmail: "On Sale",
                controller: onSaleController,
              ),
              SizedBox(height: 20.h),
              CustomTextfield(
                obsecureText: false,
                hintText: "Category",
                keyboardType: TextInputType.text,
                lebalEmail: "Category",
                controller: categoryController,
              ),
              SizedBox(height: 40.h),
              CustomButton(
                textButton: "Upload",
                buttonHeight: 60.h,
                buttonWidth: double.infinity,
                buttonColor: Colors.blue,
                fontSize: 20.sp,
                ButtonTextColor: Colors.white,
                onTap: () {
                  uploadListOfImages();
                },
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }


  Future<void> uploadListOfImages() async {
    List uploadImagesInDataBase = [];
    for (var uploadDataBaseImages in listOfImage!) {
      String uploadUrl = await UploadImage().uploadImageToImgbb(
        uploadDataBaseImages.path,
      );
      uploadImagesInDataBase.add(uploadUrl);
      setState(() {});
    }
    FirebaseFirestore.instance.collection("myUploadImagesData").add({
      "images": uploadImagesInDataBase,
      "title": titleController.text,
      "price": priceController.text,
      "description": descriptionController.text,
      "supportEmail": supportEmailController.text,
      "onSale": onSaleController.text,
      "category": categoryController.text,
    });
    titleController.clear();
    priceController.clear();
    descriptionController.clear();
    supportEmailController.clear();
    onSaleController.clear();
    categoryController.clear();
  }
}

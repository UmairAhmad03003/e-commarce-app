import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_com_project/services/upload_image_file.dart';
import 'package:e_com_project/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_text.dart';

class UpdateCategoryScreen extends StatefulWidget {
  String? currentName;
  String? currentImage;
  String? docId;

  UpdateCategoryScreen({
    super.key,
    this.currentImage,
    this.currentName,
    this.docId,
  });

  @override
  State<UpdateCategoryScreen> createState() => _UpdateCategoryScreenState();
}

class _UpdateCategoryScreenState extends State<UpdateCategoryScreen> {
  final ImagePicker _imagePicker = ImagePicker();
  File? image;

  Future<void> _getImage() async {
    XFile? pickedImages = await _imagePicker.pickImage(
      source: ImageSource.camera,
    );
    if (pickedImages != null) {
      setState(() {
        image = File(pickedImages.path);
      });
    }
  }

  TextEditingController nameController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  TextEditingController imageController = TextEditingController();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 60.h),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back_ios_new_outlined),
              ),
              SizedBox(height: 30.h),
              CustomText(
                text: "Add Category",
                fontSize: 34.sp,
                fontWeight: FontWeight.w700,
              ),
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
                  child: Center(
                    child:
                    image != null
                        ? ClipRRect(
                      borderRadius: BorderRadius.circular(10.r),
                      child: Image.file(
                        image!,
                        height: 150.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    )
                        : CachedNetworkImage(
                      imageUrl: widget.currentImage!,
                      placeholder: (context, url) {
                        return CircularProgressIndicator();
                      },
                      errorWidget: (context, url, error) {
                        return Icon(Icons.error_outline_outlined);
                      },
                    ),
                  ),
                ),
              ),
              SizedBox(height: 17.h),
              CustomTextfield(
                lebalEmail: "Name",
                hintText: "Name",
                hintTextColor: Colors.grey,
                suffixIcon: Icon(Icons.done, color: Colors.green),
                controller: nameController,
                obsecureText: false,
                hintTextPadingVertical: 9.h,
              ),
              SizedBox(height: 20.h),
              CustomTextfield(
                lebalEmail: "Gender",
                hintText: "Gender",
                hintTextColor: Color(0xff9B9B9B),
                suffixIcon: null,
                controller: genderController,
                obsecureText: false,
                hintTextPadingVertical: 3.h,
              ),
              SizedBox(height: 54.h),
              CustomButton(
                textButton: 'Add Category',
                onTap: () {
                  updateCategoryData();
                },
                buttonHeight: 50,
                buttonWidth: double.infinity,
                buttonColor: Color(0xffDB3022),
                fontSize: 14.sp,
                ButtonTextColor: Colors.white,
                isLoading: isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> updateCategoryData() async {
    setState(() {
      isLoading = true;
    });
    try {
      String? uploadImageUrl;
      if (image != null) {
        uploadImageUrl = await UploadImage().uploadImageToImgbb(image!.path);
        print("image update");
        Fluttertoast.showToast(
          msg: "Image succsfull update",
          textColor: Colors.green,
        );
      } else {
        print("image not send");
      }
      await FirebaseFirestore.instance
          .collection("CategoryData")
          .doc(widget.docId)
          .update({
        "name": nameController.text.trim(),
        "gender": genderController.text.trim(),
        "imageUrl": uploadImageUrl ?? widget.currentImage,
      });
    } on FirebaseException catch (e) {
      print("firebase erorrrrrrrrrrrr = ${e.message}");
      Fluttertoast.showToast(
        msg: "image not send erorrr",
        textColor: Colors.red,
      );
    }
    nameController.clear();
    genderController.clear();
    image = null;
    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    nameController = TextEditingController(text: widget.currentName);
    imageController = TextEditingController(text: widget.currentImage);
    genderController = TextEditingController();

    super.initState();
  }
}

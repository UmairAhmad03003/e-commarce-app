import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_com_project/services/upload_image_file.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageUploadingScreen extends StatefulWidget {
  const ImageUploadingScreen({super.key});

  @override
  State<ImageUploadingScreen> createState() => _ImageUploadingScreenState();
}

class _ImageUploadingScreenState extends State<ImageUploadingScreen> {
  File? image;
  String downloadURL = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Text("Select Image")),
          SizedBox(height: 40,),
          InkWell(
            onTap: () {
              _pickImage(ImageSource.camera);
            },
            child: Center(
              child: Container(
                height: 200,
                width: 200,
                child: image != null ? Image.file(image!) : Text("Select Image"),
              ),
            ),
          ),

          Center(
            child: TextButton(
              onPressed: () async {
                String imageURL = await UploadImage().uploadImageToImgbb(
                  image!.path,
                );
              if(imageURL.isNotEmpty){
              await  FirebaseFirestore.instance.collection("images").add({
                  "Image": imageURL,
                });
                print("url is succsful");
              }
              else{
                print("re click");
              }
              },
              child: Text("Upload"),
            ),
          ),
          downloadURL == "" ? SizedBox() : Image.network(downloadURL),
        ],
      ),
    );
  }

  ImagePicker _picker = ImagePicker();

  _pickImage(ImageSource source) async {
    final pickImage = await _picker.pickImage(source: source ,imageQuality: 70);
    if (pickImage != null) {
      image = File(pickImage.path);
      setState(() {});
    }
  }
}

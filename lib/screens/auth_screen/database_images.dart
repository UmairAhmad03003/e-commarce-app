import 'package:flutter/material.dart';
import 'package:cloudinary_url_gen/cloudinary.dart';
import 'package:cloudinary_flutter/cloudinary_context.dart';
import 'package:cloudinary_flutter/image/cld_image.dart';

class DatabaseImages extends StatelessWidget {
  final Cloudinary cloudinary;

   DatabaseImages({super.key, required this.cloudinary,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CldImageWidget(publicId: "cld-sample-2",
          cloudinary: cloudinary,
          ),
        ],
      ),
    );
  }
}





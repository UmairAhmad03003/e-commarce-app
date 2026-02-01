import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class CloudinaryUploader extends StatefulWidget {
  const CloudinaryUploader({super.key});

  @override
  State<CloudinaryUploader> createState() => _CloudinaryUploaderState();
}

class _CloudinaryUploaderState extends State<CloudinaryUploader> {
  File? _image;
  final picker = ImagePicker();
  bool _isLoading = false;
  String? uploadedUrl;

  Future pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() => _image = File(pickedFile.path));
    }
  }

  Future uploadImage() async {
    if (_image == null) return;

    setState(() => _isLoading = true);

    final cloudName = "dnaky56cm"; // Apna Cloud Name
    final uploadPreset = "My_App_DataBase"; // Apna Upload Preset
    //json ka jo key he osko ham get ni kar sakte jab tak ham osko $veribale us ena karle..
    final url = Uri.parse("https://api.cloudinary.com/v1_1/$cloudName/image/upload");


    // multipartrequest ke zarye ham files ko save karte
    // he or ese ke zarye request bejte he,
    var request = http.MultipartRequest("POST", url);

    // request bejte he multipartfile ke zarye or esme image ya koi or file save hota he j ham dete he

    request.files.add(await http.MultipartFile.fromPath('file', _image!.path));

    request.fields['upload_preset'] = uploadPreset;

    var response = await request.send();

    if (response.statusCode == 200) {
      var data = json.decode(await response.stream.bytesToString());
      setState(() {
        uploadedUrl = data['secure_url'];
        _isLoading = false;
      });
      print("✅ Uploaded: $uploadedUrl");
    } else {
      setState(() => _isLoading = false);
      print("❌ Upload Failed: ${response.statusCode}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cloudinary Upload")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _image != null
                ? Image.file(_image!, height: 200)
                : Text("No image selected"),
            SizedBox(height: 20),
            if (_isLoading) CircularProgressIndicator(),
            if (!_isLoading && uploadedUrl != null)
              Text("Uploaded URL:\n$uploadedUrl", textAlign: TextAlign.center),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  icon: Icon(Icons.photo_library),
                  label: Text("Gallery"),
                  onPressed: () => pickImage(ImageSource.gallery),
                ),
                ElevatedButton.icon(
                  icon: Icon(Icons.camera_alt),
                  label: Text("Camera"),
                  onPressed: () => pickImage(ImageSource.camera),
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: uploadImage,
              child: Text("Upload to Cloudinary"),
            ),
          ],
        ),
      ),
    );
  }
}

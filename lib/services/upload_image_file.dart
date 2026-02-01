import 'package:dio/dio.dart';
import 'package:fluttertoast/fluttertoast.dart';



class UploadImage {
    Future<String> uploadImageToImgbb(String imagePath) async {
   print("started Upload");
    var data = FormData.fromMap({
      'image': await MultipartFile.fromFile(
        imagePath,
        filename: imagePath.split("/").last,
      ),
    });
    var dio = Dio();
    print("request sent");
    var response = await dio.request(
      'https://api.imgbb.com/1/upload?expiration=600&key=b169d210023847ad0bf9cc70d6f52b74',
      options: Options(
        method: 'POST',
        validateStatus: (_) => true,
        sendTimeout: Duration(minutes: 2),
      ),
      data: data,
    );
    print("checking Status code: ${response.statusCode}");
    print("Image URL ${response.data['data']['url']}");
    if (response.statusCode == 200) {
      var imageUrl = response.data['data']['url'];
      print("Image URL: $imageUrl");
      Fluttertoast.showToast(msg: "Upload Successful!");
      return imageUrl;
    } else {
      Fluttertoast.showToast(msg: "${response.statusMessage}");
      return "";
    }
  }


}
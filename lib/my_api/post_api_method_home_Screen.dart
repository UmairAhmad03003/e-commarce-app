import 'dart:convert';
import 'dart:io';
import 'package:e_com_project/main.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'get_api.dart';

class PostApiMethodHomeScreen extends StatefulWidget {
  const PostApiMethodHomeScreen({super.key});

  @override
  State<PostApiMethodHomeScreen> createState() =>
      _PostApiMethodHomeScreenState();
}

class _PostApiMethodHomeScreenState extends State<PostApiMethodHomeScreen> {
  var token = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: IconButton(
              onPressed: () {
                _postApiMethod();
              },
              icon: Icon(Icons.login),
            ),
          ),
        ],
      ),
    );
  }

  _postApiMethod() async {
    try {
      var response = await http.post(
        Uri.parse("https://api.escuelajs.co/api/v1/auth/login"),
        body: jsonEncode({"email": "john@mail.com", "password": "changeme"}),
        headers: {"Content-Type": "application/json"},
      );
      print(response.statusCode);
      if (response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("yor are login"),
            backgroundColor: Colors.green,
          ),
        );
        var data = response.body;
        var jsonData = jsonDecode(data);
        print("jsonData :  ${jsonData["access_token"]}");
        token = jsonData["access_token"];
        print("token $token");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => GetApi(
            token: token,
          )),
        );
        setState(() {});

      } else {
        print(response.statusCode);
      }
    }

   on SocketException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("network error $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}

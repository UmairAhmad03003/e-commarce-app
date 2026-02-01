import 'dart:convert';
import 'dart:developer';

// import 'package:chat_ai/model/productsmodel.dart';
// import 'package:chat_ai/model/userModel.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'models/product_model.dart';
import 'models/product_models.dart';

class ApiScreen extends StatefulWidget {
  const ApiScreen({super.key});

  @override
  State<ApiScreen> createState() => _ApiScreenState();
}

class _ApiScreenState extends State<ApiScreen> {
  var token = "";
  Welcome? user;


  List<ProductModel> allProducts = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: IconButton(
              onPressed: () {
                _login();
              },
              icon: Icon(Icons.login),
            ),
          ),
          IconButton(
            onPressed: () {
              _getUserByToken();
            },
            icon: Icon(Icons.person),
          ),

          IconButton(
            onPressed: () {
              _getProducts();
            },
            icon: Icon(Icons.production_quantity_limits_outlined),
          ),
          Column(children: [Text("${user?.name}"), Text("${user?.email}")]),
          Expanded(
            child: ListView.builder(
              itemCount: allProducts.length,
              itemBuilder: (context, i) {
                var product = allProducts[i];
                return Column(
                  children: [
                    Image.network(product.images![0]),
                    Text(product.title ?? ""),
                    Text(product.price.toString() ?? ""),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  _login() async {
    ///option 1
    var response = await http.post(
      Uri.parse("https://api.escuelajs.co/api/v1/auth/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": "john@mail.com", "password": "changeme"}),
    );
    print(response.statusCode);
    if (response.statusCode == 201) {
      var data = response.body;
      var jsonData = jsonDecode(data);
      print(jsonData["access_token"]);
      token = jsonData["access_token"];
      setState(() {});
    } else {
      print("failed");
    }
    //
    //   // //option 2
    //   // var header = {"Content-Type": "application/json"};
    //   // var body = jsonEncode({"email": "john@mail.com", "password": "changeme"});
    //   //
    //   // var response2 = await http.post(
    //   //   Uri.parse("https://api.escuelajs.co/api/v1/auth/login"),
    //   //   headers: header,
    //   //   body: body,
    //   // );
    //   // print(response2.statusCode);
    //   // if (response2.statusCode == 201) {
    //   //   var data2 = response2.body;
    //   //   var josnData2 = jsonDecode(data2);
    //   //   print(josnData2["access_token"]);
    //   // } else {
    //   //   print("failed");
    //   // }
  }

  //
  _getUserByToken() async {
    var response = await http.get(
      Uri.parse("https://api.escuelajs.co/api/v1/auth/profile"),
      headers: {"Authorization": "Bearer $token"},
    );
    if (response.statusCode == 200) {
      user = welcomeFromJson(response.body);
      setState(() {});
      print(user?.email);
    } else {
      print(response.body);
    }
  }

  _getProducts() async {
    var response = await http.get(
      Uri.parse("https://api.escuelajs.co/api/v1/products"),
    );
    if (response.statusCode == 200) {
       allProducts = productModelFromJson(response.body);
      setState(() {});
    } else {
      print(response.body);
    }
  }
}

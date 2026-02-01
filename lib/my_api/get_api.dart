import 'package:e_com_project/api_app/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'get_product_api_method.dart';

class GetApi extends StatefulWidget {
  var token;

  GetApi({super.key, required this.token});

  @override
  State<GetApi> createState() => _GetApiState();
}

class _GetApiState extends State<GetApi> {
  Welcome? user;

  final String token = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              height: 50,
              width: 200,
              color: Colors.blue,
              child: Center(child: Text("email : ${user?.email ?? ""}")),
            ),
          ),
          SizedBox(height: 50),
          Center(
            child: Container(
              height: 50,
              width: 200,
              color: Colors.blue,
              child: Center(child: Text("password : ${user?.password ?? ""}")),
            ),
          ),
          SizedBox(height: 60),
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => GetProductApiMethod()),
              );
            },
            child: Text("next"),
          ),
        ],
      ),
    );
  }

  getApi() async {
    var response = await http.get(
      Uri.parse("https://api.escuelajs.co/api/v1/auth/profile"),
      headers: {"Authorization": "Bearer ${widget.token}"},
    );
    if (response.statusCode == 200) {
      user = welcomeFromJson(response.body);
      setState(() {});
      print("email : ${user?.email}");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Data is Correct"),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response.body), backgroundColor: Colors.red),
      );
    }
  }
}

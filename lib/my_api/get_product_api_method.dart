import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../api_app/models/product_models.dart';

class GetProductApiMethod extends StatefulWidget {
  const GetProductApiMethod({super.key});

  @override
  State<GetProductApiMethod> createState() => _GetProductApiMethodState();
}

class _GetProductApiMethodState extends State<GetProductApiMethod> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListView.builder(
              itemCount: productList.length,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 100,
                    width: 200,
                    color: Colors.amber,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.network(productList[index].images![0]),
                        Text(productList[index].title ?? ""),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  List<ProductModel> productList = [];

  getProducts() async {
    var response = await http.get(
      Uri.parse("https://api.escuelajs.co/api/v1/products"),
    );
    if (response.statusCode == 200) {
      productList = productModelFromJson(response.body);
      setState(() {});
    } else {
      print("error");
    }
  }
}

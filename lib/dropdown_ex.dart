import 'package:flutter/material.dart';

class DropDownExample extends StatefulWidget {
  @override
  _DropDownExampleState createState() => _DropDownExampleState();
}

class _DropDownExampleState extends State<DropDownExample> {
  String selectedValue = "Apple"; // default value

  final List<String> items = ['Apple', 'Banana', 'Mango', 'Orange'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dropdown Example")),
      body: Center(
        child: PopupMenuButton<String>(
          onSelected: (String value) {
            setState(() {
              selectedValue = value;
            });
          },
          itemBuilder: (BuildContext context) {
            return items.map((String choice) {
              return PopupMenuItem<String>(
                value: choice,
                child: Text(choice),

              );
            }).toList();
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(

              mainAxisSize: MainAxisSize.min,
              children: [
                Text(selectedValue, style: TextStyle(fontSize: 18)),
                Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

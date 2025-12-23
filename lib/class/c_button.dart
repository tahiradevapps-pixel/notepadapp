import 'dart:developer';

import 'package:flutter/material.dart';

class CButton extends StatefulWidget {
  const CButton({super.key});

  @override
  State<CButton> createState() => _CButtonState();
}

class _CButtonState extends State<CButton> {
  // List fruits = ["Apple", "Orange", "Kevi"];
  String? selectedvalue;
  String? selectedpopupvalue;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("button")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              FloatingActionButton(
                backgroundColor: Colors.yellow,
                shape: CircleBorder(
                  side: BorderSide(color: Colors.black, width: 3),
                ),
                onPressed: () {},
                child: Icon(Icons.add),
              ),
              FilledButton(
                onPressed: () {},
                child: Text("click me"),
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  shadowColor: Colors.blueGrey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                    side: BorderSide(color: Colors.black26),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: Container(child: Text("qwerty")),
              ),

              SizedBox(height: 30),

              // Container(color: Colors.black, width: 200, height: 300),
              DropdownButton(
                value: selectedvalue,
                items: [
                  DropdownMenuItem(value: "apple", child: Text("Apple")),
                  DropdownMenuItem(value: "orange", child: Text("Orange")),
                ],

                onChanged: (value) {
                  log(value.toString());
                  selectedvalue = value;
                  setState(() {});
                },
              ),
              SizedBox(height: 10),

              Row(
                children: [
                  Text(selectedpopupvalue ?? ''),
                  PopupMenuButton(
                    initialValue: selectedpopupvalue,

                    // child: Text(selectedpopupvalue.toString()),
                    onSelected: (value) {
                      selectedpopupvalue = value;
                      setState(() {});
                    },
                    itemBuilder: (context) {
                      return [
                        PopupMenuItem(child: Text("Clothes"), value: "clothes"),
                        PopupMenuItem(child: Text("TV"), value: "tv"),
                      ];
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

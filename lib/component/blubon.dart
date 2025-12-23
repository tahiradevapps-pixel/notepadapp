import 'package:flutter/material.dart';
//import 'package:notepadapp/cutom_image.dart';
class BlubOn extends StatelessWidget {
  const BlubOn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            
          },
          icon: Icon(Icons.opacity),
        ),
        title: Text("blubOn"),
      ),
    );
  }
}
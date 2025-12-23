import 'package:flutter/material.dart';

class Bluboff extends StatelessWidget {
  const Bluboff({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            
          },
          icon: Icon(Icons.opacity),
        ),
        title: Text("blubOff"),
      ),
    );
  }
}
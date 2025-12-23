import 'package:flutter/material.dart';
import 'package:notepadapp/view/FirsrScreen.dart/widget/welcome_widget.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool checkvalue = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          WelcomeWidget(),
          Checkbox(
            value: checkvalue,
            activeColor: Colors.black,
            checkColor: Colors.yellow,

            onChanged: (value) {
              checkvalue = value!;
              setState(() {});
            },
          ),
        ],
      ),
    );
  }
}

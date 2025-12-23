import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:notepadapp/view/FirsrScreen.dart/welcomeScreen.dart';
import 'package:notepadapp/view/FirsrScreen.dart/widget/homeScreen.dart';
import 'package:notepadapp/view/FirsrScreen.dart/widget/profileScreen.dart';

class BottomNavigationScreen extends StatefulWidget {
  const BottomNavigationScreen({super.key});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

GlobalKey<ScaffoldState> drawerKey = GlobalKey();

class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
  int currentIndex = 0;

  List<Widget> currentWidgets = [WelcomeScreen(), ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    log("refrelsh");
    return Scaffold(
      key: drawerKey,
      drawer: Drawer(
        backgroundColor: Colors.blue,
        child: Column(children: [
           
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          log("our value is $value");
          currentIndex = value;
          log("our current index value is $currentIndex");

          setState(() {});
        },

        selectedIconTheme: IconThemeData(color: Colors.amber),
        selectedLabelStyle: TextStyle(color: Colors.amber),
        showSelectedLabels: false,
        showUnselectedLabels: false,
        elevation: 10.0,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "welcome"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Person"),
        ],
      ),

      body: currentWidgets[currentIndex],
    );
  }
}

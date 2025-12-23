import 'package:flutter/material.dart';
import 'package:notepadapp/bottomnavigation.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            drawerKey.currentState?.openDrawer();
          },
          icon: Icon(Icons.opacity),
        ),
        title: Text("Profile"),
      ),
    );
  }
}

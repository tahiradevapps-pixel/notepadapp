import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:notepadapp/utils/app_assets.dart';
import 'package:notepadapp/utils/app_colors.dart';
import 'package:notepadapp/utils/app_text.dart';

class Accountscreen extends StatelessWidget {
  const Accountscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        shadowColor: AppColors.white,
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: AppColors.blue, 
              ),
              child: Text(
                "Menu",
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const ListTile(title: Text("Home")),
            const ListTile(title: Text("Account")),
            const ListTile(title: Text("Logout")),
          ],
        ),
      ),

      appBar: AppBar(
        backgroundColor: AppColors.blue,
        centerTitle: true,
        title: const Text(
          "ACCOUNT",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              onPressed: () {
            
              },
              icon: const Icon(
                Icons.settings,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

          
            CircleAvatar(
              radius: 40,
              backgroundColor: AppColors.blue,
              child: const Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 10),
            Text(
              "YOUR NAME",
              style: TextStyle(color: AppColors.black, fontSize: 18),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  CustomField(label: "YOUR NAME"),
                  SizedBox(height: 15),
                  CustomField(label: "BANK ACCOUNT"),
                  SizedBox(height: 15),
                  CustomField(label: "EMAIL"),
                  SizedBox(height: 15),
                  CustomField(label: "PHONE NUMBER"),
                  SizedBox(height: 15),
                  CustomField(label: "YOUR ADDRESS", maxLines: 3),
                ],
              ),
            ),

            const SizedBox(height: 25),

            
            SizedBox(
              width: 180,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  "Save Changes",
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

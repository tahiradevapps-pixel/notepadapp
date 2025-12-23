import 'package:flutter/material.dart';
import 'package:notepadapp/bottomnavigation.dart';
import 'package:notepadapp/utils/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Container(
          color: Colors.white,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: AppColors.white),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    'Hello User',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Home'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text('Settings'),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),

      appBar: AppBar(
        backgroundColor: AppColors.blue,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu),
            color: Colors.white,
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.arrow_back_ios, size: 16, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'TRANSACTION',
              style: TextStyle(color: Colors.white, letterSpacing: 2),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            color: Colors.white, // settings icon white
            onPressed: () {},
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.blue,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(16),
                  ),
                ),
                padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                child: Column(
                  children: [
                    Text(
                      'SCAN THIS QR CODE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        letterSpacing: 1.0,
                      ),
                    ),
                    SizedBox(height: 20),

                    // QR image (replace with your asset)
                    Container(
                      width: 180,
                      height: 180,
                      padding: EdgeInsets.all(10),
                      color: Colors.white, // white box behind QR
                      child: Image.asset('assets/images/Qrcode.png', fit: BoxFit.contain),
                    ),

                    SizedBox(height: 24),
                    // Name and email column
                    Column(
                      children: [
                        Text(
                          'YOUR NAME',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'your-email@email.com',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 18),
                  ],
                ),
              ),

        
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 26, horizontal: 20),
                child: Column(
                  children: [
                    Text(
                      'Try BARCODE',
                      style: TextStyle(
                        color: Colors.grey[800],
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 16),

                  
                    Image.asset(
                      'assets/images/Brcod.png',
                      width: 220,
                      height: 70,
                      fit: BoxFit.contain,
                    ),

                    SizedBox(height: 24),
                    Text(
                      "Can't scan the QR Code?",
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    SizedBox(height: 6),
                    GestureDetector(
                      onTap: () {
                     
                      },
                      child: Text(
                        'Try Bank Account',
                        style: TextStyle(
                          color: AppColors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

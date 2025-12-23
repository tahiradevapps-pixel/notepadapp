//import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:notepadapp/utils/app_colors.dart';

class Paymentscreen extends StatelessWidget {
  Paymentscreen({super.key});

  final List<Map<String, dynamic>> items = [
    {'icon': Icons.water_drop, 'label': 'Water', 'color': AppColors.blue2},
    {
      'icon': Icons.lightbulb,
      'label': 'Electricity',
      'color': AppColors.orange,
    },
    {
      'icon': Icons.local_fire_department,
      'label': 'Gas',
      'color': AppColors.red,
    },
    {
      'icon': Icons.shopping_bag,
      'label': 'Shopping',
      'color': AppColors.purple,
    },
    {'icon': Icons.phone_android, 'label': 'Phone', 'color': AppColors.blue},
    {
      'icon': Icons.credit_card,
      'label': 'Credit Card',
      'color': AppColors.green,
    },

    {'icon': Icons.shield, 'label': 'Insurance', 'color': AppColors.teal},
    {'icon': Icons.home, 'label': 'Mortgage', 'color': AppColors.indigo},
    {
      'icon': Icons.description,
      'label': 'Other Bills',
      'color': AppColors.brown,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      drawer: Drawer(
        child: Container(
          color: Colors.white,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: AppColors.blue),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    'Menu',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                    textAlign: TextAlign.center,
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
       
          children: [
            IconButton(
              icon: Icon(Icons.arrow_back_ios),
              color: Colors.white,
              onPressed: () {},
            ),

            SizedBox(width: 4),
            Text(
              'PAYMENT',
              style: TextStyle(color: Colors.white, letterSpacing: 2),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            color: Colors.white,
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: height * 0.28,
              width: width,
              decoration: BoxDecoration(
                color: AppColors.blue,
                borderRadius: const BorderRadius.only(
                  bottomRight: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),
              ),

              child: Center(
                child: Padding(
                  padding: EdgeInsets.only(left: 30, right: 70),
                  child: ListTile(
                    leading: Container(
                      width: 60,
                      height: 60,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.person,
                        size: 40,
                        color: AppColors.blue,
                      ),
                    ),
                    title: Text(
                      "BALANCE",
                      style: TextStyle(color: AppColors.blue2, fontSize: 14),
                    ),
                    subtitle: Text(
                      "\$4, 180.20",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: items.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final item = items[index];
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,

                        color: item['color'],
                      ),
                      child: IconButton(
                        icon: Icon(item['icon'], size: 30, color: Colors.white),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Tapped ${item['label']}')),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['label'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                );
              },
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: Text(
                  'more >>',
                  style: TextStyle(color: AppColors.blue2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

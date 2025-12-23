import 'package:flutter/material.dart';
import 'package:notepadapp/utils/app_assets.dart';
import 'package:notepadapp/utils/app_colors.dart';


class ExchangeScreen extends StatelessWidget {
  const ExchangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String amount1 = "1000.00";
    String amount2 = "780.00";
   
    List<String> table = ["1", "2", "3", "4", "5", "6", "7", "8", "9", ];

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
              'EXCHANGE',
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
      body: Column(
        children: [
       
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                AppImages.dollar, 
                width: width * 0.3,
                height: height * 0.2,
                fit: BoxFit.contain,
              ),
              SizedBox(width: 5),
              Image.asset(
                AppImages.cnct, 
                width: width * 0.3,
                height: height * 0.2,
                fit: BoxFit.contain,
              ),
              SizedBox(width: 5),
              Image.asset(
                AppImages.euro,
                width: width * 0.3,
                height: height * 0.2,
                fit: BoxFit.contain,
              ),
            ],
          ),
          SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                      decoration: BoxDecoration(
                   
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Text("\$", style: TextStyle(fontSize: 15)),
                          Icon(Icons.arrow_drop_down),
                        ],
                      ),
                    ),
                    SizedBox(width: 18),
                    Expanded(
                      child: Text(
                        amount1,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.blue2,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 14),
                Text(
                  "CONVERT TO",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                SizedBox(height: 14),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Text("\€", style: TextStyle(fontSize: 15)),
                          Icon(Icons.arrow_drop_down),
                        ],
                      ),
                    ),
                    SizedBox(width: 18),
                    Expanded(
                      child: Text(
                        amount2,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.blue2,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          SizedBox(height: 25),

       
          Expanded( 
            child: GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 18),
              itemCount: table.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 2, 
              ),
              itemBuilder: (context, index) {
                String key = table[index];
                return Container(
                  decoration: BoxDecoration(
                      color: AppColors.blue,
                      borderRadius: BorderRadius.circular(6)),
                  child: Center(
                    child: Text(
                      key,
                      style: TextStyle(
                          fontSize: 18,
                          color: AppColors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

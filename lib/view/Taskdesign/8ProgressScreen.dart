import 'package:flutter/material.dart';
import 'package:notepadapp/utils/app_colors.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      drawer: Drawer(
        shadowColor: AppColors.white,
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: AppColors.blue),
              child: Text(
                "Menu",
                style: TextStyle(color: AppColors.white, fontSize: 14),
              ),
            ),
            const ListTile(title: Text("Progress")),
            const ListTile(title: Text("Transit Cmplt")),
          ],
        ),
      ),

      appBar: AppBar(
        backgroundColor: AppColors.blue,
        leading: Icon(Icons.menu, color: Colors.white),

        title: Text("TRANSACTION", style: TextStyle(color: AppColors.white)),
        centerTitle: true,
        actions: [Icon(Icons.settings, color: Colors.white)],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: height * 0.25,
              width: width,
              decoration: BoxDecoration(
                color: AppColors.blue,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.only(bottom: 5, top: 120),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),

                      child: Text("COMPLETE"),
                    ),
                    SizedBox(width: 8),
                    TextButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(221, 24, 23, 23),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),

                      child: Text("IN PROGRESS"),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                children: [
                  transactionTile(
                    AppColors.blue,
                    'Lorem Ipsum Company',
                    'Received payment',
                    '\$2,030.80',
                  ),
                  transactionTile(
                    AppColors.blue2,
                    'Auctor Elit Ltid',
                    'Transfer money',
                    '-\$450.00',
                  ),
                  transactionTile(
                    AppColors.teal,
                    'Lectus Sit Amet est',
                    'Gas & Electricity payment',
                    '-\$239.50',
                  ),
                  transactionTile(
                    AppColors.orange,
                    'Congue Quisue',
                    'Withdraw money',
                    '-\$1,500.00',
                  ),
                  transactionTile(
                    AppColors.blue,
                    'Auctor Elit Ltd',
                    'Transfer money',
                    '-\$1,500.00',
                  ),
                  transactionTile(
                    AppColors.teal,
                    'Lectus Sit Amet est',
                    'Gas & Electricity payment',
                    '-\$239.50',
                  ),

                  transactionTile(
                    AppColors.red,
                    'Congue Quisue',
                    'Withdraw Money',
                    '-\$1,500.00',
                  ),
                  transactionTile(
                    AppColors.blue2,
                    'Auctor Elit Ltid',
                    'Transfer money',
                    '-\$450.00',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget transactionTile(
  Color color,
  String title,
  String subtitle,
  String amount,
) {
  return ListTile(
    leading: Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    ),
    title: Text(title, style: TextStyle(color: AppColors.black, fontSize: 12)),
    subtitle: Text(
      subtitle,
      style: TextStyle(color: AppColors.black, fontSize: 12),
    ),
    trailing: Text(
      amount,
      style: TextStyle(color: AppColors.black, fontSize: 12),
    ),
  );
}

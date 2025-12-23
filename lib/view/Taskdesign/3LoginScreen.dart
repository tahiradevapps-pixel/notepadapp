import 'package:flutter/material.dart';
import 'package:notepadapp/utils/app_colors.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Scaffold(
        drawer: Drawer(
          child: ListView(
            children: const [
              DrawerHeader(child: Text("Menu")),
              ListTile(title: Text("Home")),
              ListTile(title: Text("Profile")),
              ListTile(title: Text("Logout")),
            ],
          ),
        ),

        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          title: Text(
            "Bank App",
            style: TextStyle(color: AppColors.white, fontSize: 18),
          ),
          backgroundColor: AppColors.blue,
        ),

        body: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: height * 0.45,
                    width: width,
                    decoration: BoxDecoration(
                      color: AppColors.blue,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                  ),
                  Positioned(
                    top: height * 0.02,
                    left: 0,
                    right: 0,
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(15),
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
                        const SizedBox(height: 6),
                        const Text(
                          "YOUR NAME",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "yourmail@email.com",
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: width * 0.50,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(color: AppColors.black, blurRadius: 10),
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                "BALANCE",
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "\$4,180.20",
                                style: TextStyle(
                                  color: AppColors.black,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.blue,
                                ),
                                child: Text(
                                  "TRANSFER",
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'LATEST TRANSACTIONS',
                      style: TextStyle(color: AppColors.blue2, fontSize: 18),
                    ),
                    const SizedBox(height: 10),

                    ListView(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      children: [
                        transactionTile(
                          AppColors.blue,
                          'Lorem Ipsum Company',
                          'Received Payment',
                          '\$2,030.80',
                        ),
                        transactionTile(
                          AppColors.blue,
                          'Auctor Elit Ltid',
                          'Transfer Money',
                          '-\$450.00',
                        ),
                        transactionTile(
                          AppColors.blue,
                          'Lectus Sit Amet est',
                          'Gas & Electricity Payment',
                          '-\$239.50',
                        ),
                        transactionTile(
                          AppColors.blue,
                          'Congue Quisue',
                          'Withdraw Money',
                          '-\$1,500.00',
                        ),
                      ],
                    ),
                    // ListView.builder(
                    //   itemCount: 4,
                    //   shrinkWrap: true,
                    //   itemBuilder: (context, index) => transactionTile(
                    //     AppColors.blue,
                    //     'Lorem Ipsum Company',
                    //     'Received Payment',
                    //     '\$2,030.80',
                    //   ),
                    // ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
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
      title: Text(
        title,
        style: TextStyle(color: AppColors.black, fontSize: 12),
      ),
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
}

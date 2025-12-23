import 'package:flutter/material.dart';
import 'package:notepadapp/utils/app_colors.dart';

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  String? selectedBank;
  String? selectedCurency;
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      drawer: Drawer(
        child: Container(
          height: height * 0.15,
          width: width * 1.54,
          color: AppColors.blue,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: AppColors.blue),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    'Hello User',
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
            color: Colors.white,
            onPressed: () {},
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  "assets/images/Transt.png",
                  width: width * 0.3,
                  height: height * 0.3,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "From Bank Account",
                style: TextStyle(color: AppColors.blue, fontSize: 14),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: 5),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "00123456",
                ),
              ),
              SizedBox(height: 20),
              Text(
                "To Bank Account",
                style: TextStyle(color: AppColors.blue, fontSize: 14),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: 5),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.white),
                ),
                child: DropdownButton<String>(
                  value: selectedBank,
                  hint: Text("Select"),
                  underline: SizedBox(),
                  isExpanded: true,
                  items: [
                    DropdownMenuItem(value: "HBL", child: Text("HBL")),
                    DropdownMenuItem(value: "Meezan", child: Text("Meezan")),
                    DropdownMenuItem(value: "UBL", child: Text("UBL")),
                    DropdownMenuItem(value: "MCB", child: Text("MCB")),
                    DropdownMenuItem(value: "Allied", child: Text("Allied")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedBank = value;
                    });
                  },
                ),
              ),
              SizedBox(height: 20),

              Text(
                "Amount",
                style: TextStyle(color: AppColors.blue, fontSize: 14),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: 5),

              Row(
                children: [
                  Expanded(
                    child: Container(
                      width: width * 0.32,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.white),
                      ),
                      child: DropdownButton<String>(
                        value: selectedCurency,
                        hint: Text("\$"),
                        underline: SizedBox(),
                        isExpanded: true,
                        items: [
                          DropdownMenuItem(value: "PKR", child: Text("PKR")),
                          DropdownMenuItem(value: "€", child: Text("€")),
                          DropdownMenuItem(value: "¥", child: Text("¥")),
                          DropdownMenuItem(value: "₹", child: Text("₹")),
                        ],
                        onChanged: (value) {
                          setState(() {
                            selectedCurency = value;
                          });
                        },
                      ),
                    ),
                  ),

                  SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "2, 195.00",
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6),

              Text(
                "Messages",
                style: TextStyle(color: AppColors.blue, fontSize: 14),
                textAlign: TextAlign.left,
              ),
              SizedBox(height: 5),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Write messages...",
                ),
              ),
              SizedBox(height: 26),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blue,
                    ),

                    onPressed: () {},

                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 10,
                      ),
                      child: Text(
                        "SEND",
                        style: TextStyle(color: AppColors.white, fontSize: 12),
                      ),
                    ),
                  ),
                  SizedBox(width: 5),
                  Text(
                    "or",
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  SizedBox(width: 18),
                  OutlinedButton(
                    onPressed: () {},
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 10,
                      ),
                      child: Text(
                        "CANCEL",
                        style: TextStyle(color: Colors.black, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

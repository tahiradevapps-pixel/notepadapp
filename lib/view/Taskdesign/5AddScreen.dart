import 'package:flutter/material.dart';
import 'package:notepadapp/component/custom_text.dart';
import 'package:notepadapp/utils/app_colors.dart';
import 'package:notepadapp/view/Taskdesign/6ScanScreen.dart';

class Addscreen extends StatelessWidget {
  const Addscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      drawer: Drawer(
        shadowColor: AppColors.white,
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: AppColors.blue),
              child: Text(
                "Menu",
                style: TextStyle(color: AppColors.white, fontSize: 18),
              ),
            ),
            const ListTile(title: Text("Home")),
            const ListTile(title: Text("Add Card")),
          ],
        ),
      ),

      appBar: AppBar(
        backgroundColor: AppColors.blue,
        title: Text("ADD CARD", style: TextStyle(color: AppColors.white)),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  "assets/images/adcard.jpeg",
                  width: width * 0.7,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 20),

              const TextField(
                decoration: InputDecoration(
                  labelText: "YOUR NAME",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              const TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "CARD NUMBER",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        labelText: "MONTH",
                        border: OutlineInputBorder(),
                      ),
                      items: List.generate(
                        12,
                        (i) => DropdownMenuItem(
                          value: "${i + 1}",
                          child: Text("${i + 1}"),
                        ),
                      ),
                      onChanged: (value) {},
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        labelText: "YEAR",
                        border: OutlineInputBorder(),
                      ),
                      items: List.generate(
                        10,
                        (i) => DropdownMenuItem(
                          value: "${2024 + i}",
                          child: Text("${2024 + i}"),
                        ),
                      ),
                      onChanged: (value) {},
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              const TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "CVV",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              const TextField(
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "PHONE NUMBER",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "* Your info is safe & secured.\n* Card info will be used for payments only.",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),

              const SizedBox(height: 25),

              Center(
                child: SizedBox(
                  width: 160,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Scanscreen()),
                      );
                    },
                    child: Text(" Link card"),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

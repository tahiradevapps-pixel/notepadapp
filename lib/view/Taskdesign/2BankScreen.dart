import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:notepadapp/component/custom_text.dart';
import 'package:notepadapp/utils/app_assets.dart';
import 'package:notepadapp/utils/app_colors.dart';

class Bankscreen extends StatelessWidget {
  const Bankscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final widthScreen = MediaQuery.of(context).size.width;
    final heightScreen = MediaQuery.of(context).size.height;
    final checkvalue = false;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: heightScreen * 0.25,
                width: widthScreen * 1.54,
                decoration: BoxDecoration(
                  color: AppColors.blue,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AppImages.bankimage,
                          width: 60,
                          height: 60,
                          color: AppColors.white,
                        ),
                        SizedBox(width: 15),
                        Image.asset(
                          AppImages.link,
                          width: 50,
                          height: 50,
                          color: AppColors.white,
                        ),
                        SizedBox(width: 15),
                        Image.asset(
                          AppImages.mobile,
                          width: 70,
                          height: 70,
                          color: AppColors.white,
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Connect to your bank account",
                      style: TextStyle(color: AppColors.white, fontSize: 15),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: widthScreen * 0.075),
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Your Name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 12,
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Bank Account",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 12,
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Email",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 12,
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                    TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Password",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10),

              Text(
                "Use 6 Characters with a mix of letters, numbers & symbols",
                style: TextStyle(color: AppColors.blue2, fontSize: 12),
              ),

              SizedBox(height: 20),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: widthScreen * 0.075),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Checkbox(
                    value: checkvalue,
                    activeColor: Colors.black,
                    onChanged: (value) {},
                  ),
                  title: Text(
                    "By signing up, you agree to",
                    style: TextStyle(color: AppColors.black, fontSize: 13),
                  ),
                  subtitle: Text(
                    "Banks Term of Use & Privacy Policy",
                    style: TextStyle(color: AppColors.black, fontSize: 13),
                  ),
                ),
              ),

              SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 45,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 25),
                      ),
                      child: Text(
                        "SIGN UP",
                        style: TextStyle(color: AppColors.white, fontSize: 14),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    "or",
                    style: TextStyle(color: AppColors.black, fontSize: 15),
                  ),
                  SizedBox(width: 10),
                  Container(
                    height: 45,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 20),
                      ),
                      child: Text(
                        "CANCEL",
                        style: TextStyle(color: AppColors.black, fontSize: 14),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              customRichText(title1: "Already signed up?", title2: "Log in"),

              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

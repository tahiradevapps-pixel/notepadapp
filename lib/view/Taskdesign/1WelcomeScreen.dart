import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:notepadapp/component/custom_text.dart';
import 'package:notepadapp/utils/app_assets.dart';
import 'package:notepadapp/utils/app_colors.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

 
  @override
  Widget build(BuildContext context) {
    final widthScreen = MediaQuery.of(context).size.width;
    final heightScreen = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
           
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: heightScreen * 0.35,
                  width: widthScreen,
                  decoration: BoxDecoration(
                    color: AppColors.blue,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                ),
                Positioned(
                  top: 25,
                  child: Text(
                    "WELCOME!",
                    style: TextStyle(color: AppColors.white, fontSize: 28),
                  ),
                ),
                Positioned(
                  top: 95,
                  child: SvgPicture.asset(
                    AppImages.bankimage,
                    color: AppColors.white,
                    width: 90,
                    height: 90,
                  ),
                ),
              ],
            ),

            SizedBox(height: 40),

    
            Container(
              width: widthScreen * 0.85, 
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Username or Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                ),
              ),
            ),

            SizedBox(height: 18),

            
            Container(
              width: widthScreen * 0.85,
              child: TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                ),
              ),
            ),

            SizedBox(height: 25),

          
            Container(
              width: widthScreen * 0.40,
              height: 48,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "LOG IN",
                  style: TextStyle(color: AppColors.white, fontSize: 18),
                ),
              ),
            ),

            SizedBox(height: 25),

          //  customText(title: "Forgot password", fontsize: 18),

            SizedBox(height: 15),

            customRichText(title1: "New to Bank App? ", title2: "Sign Up"),
          ],
        ),
      ),
    );
  }
}

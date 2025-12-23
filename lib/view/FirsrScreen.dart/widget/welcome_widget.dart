import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:notepadapp/utils/app_assets.dart';

class WelcomeWidget extends StatelessWidget {
  const WelcomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final heightScreen = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Column(children: [Center(child: Text("dta"))]),
    );
    //
    // Stack(
    //   alignment: Alignment.center,
    //   children: [
    //     Container(
    //       width: double.infinity,
    //       height: heightScreen * 0.3,
    //       color: Colors.blue,
    //       child: Center(child: Column(children: [Text("data")])),
    //     ),

    //     // Positioned(
    //     //   top: 20,
    //     //   child: Text("Welcome", style: TextStyle(color: Colors.white)),
    //     // ),
    //     // Positioned(
    //     //   top: 50,
    //     //   child: SvgPicture.asset(
    //     //     AppImages.bankimage,
    //     //     width: 100,
    //     //     height: 100,
    //     //     semanticsLabel: 'Dart Logo',
    //     //   ),
    //     // ),
    //   ],
    // );
  }
}

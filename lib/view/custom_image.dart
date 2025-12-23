import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
//import 'package:notepadapp/component/blubon.dart';
import 'package:notepadapp/utils/app_assets.dart';
import 'package:notepadapp/utils/app_colors.dart';

// class MyFirst extends StatefulWidget {
//   @override
//   State<StatefulWidget> createState() {
//     return _MyFirstState();
//   }
// }

// class _MyFirstState extends State<MyFirst> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold();
//   }
// }

class CImage extends StatefulWidget {
  const CImage({super.key});

  @override
  State<CImage> createState() => _CImageState();
}

class _CImageState extends State<CImage> {
  bool switchbutton = false;
  @override
  Widget build(BuildContext context) {
    final heightscreen = MediaQuery.of(context).size.height;
    final widthscreen = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.orange,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          switchbutton == false
              ? SvgPicture.asset(
                  AppImages.bluboff,
                  semanticsLabel: "logo",
                  width: 100,
                  height: 100,
                )
              : SvgPicture.asset(
                  AppImages.blubon,
                  semanticsLabel: "Icon",
                  width: 100,
                  height: 100,
                ),
          SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              switchbutton = !switchbutton;
              setState(() {});
            },
            child: Text(switchbutton == false ? "Off" : "On"),
          ),
        ],
      ),
    );
  }
}

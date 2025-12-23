import 'package:flutter/material.dart';
import 'package:notepadapp/utils/app_colors.dart';

Widget customText({
  required String title,
  double fontsize = 14,
  required dynamic color,
 required dynamic fontweight,
}) {
  // return Text(
  //   title,
  //   style: TextStyle(color: AppColors.black, fontSize: fontsize),
  // );
  var style;
  return Text(title, style: TextStyle( ));
}

Widget customRichText({required String title1, required String title2}) {
  return RichText(
    text: TextSpan(
      children: [
        TextSpan(
          text: title1,
          style: TextStyle(color: Colors.black),
        ),
        TextSpan(
          text: title2,
          style: TextStyle(color: const Color.fromARGB(255, 59, 117, 193)),
        ),
      ],
    ),
  );
}

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:notepadapp/class/c_button.dart';
import 'package:notepadapp/component/blubon.dart';
import 'package:notepadapp/view/FirsrScreen.dart/registerScreen.dart';
import 'package:notepadapp/view/Taskdesign/10ExchangScreen.dart';

import 'package:notepadapp/view/Taskdesign/4AccountScreen.dart';
import 'package:notepadapp/view/Taskdesign/5AddScreen.dart';
import 'package:notepadapp/view/Taskdesign/2BankScreen.dart';
import 'package:notepadapp/view/Taskdesign/3LoginScreen.dart';
import 'package:notepadapp/view/Taskdesign/WelcomScreen.dart';
import 'package:notepadapp/view/Taskdesign/6ScanScreen.dart';
import 'package:notepadapp/view/Taskdesign/8ProgressScreen.dart';
import 'package:notepadapp/view/Taskdesign/7TransactionScreen.dart';
import 'package:notepadapp/view/Taskdesign/9PaymentScreen.dart';
import 'utils/Taskdesign/WelcomeScreen.dart';
import 'package:notepadapp/view/Taskdesign/1WelcomeScreen.dart';
//import 'package:notepadapp/view/Taskdesign/CustomImage.dart';
import 'package:notepadapp/view/custom_image.dart';
//import 'package:notepadapp/bottomnavigation.dart';
//import 'package:notepadapp/view/FirsrScreen.dart/welcomeScreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: RegisterScreen(),
    );
  }
}

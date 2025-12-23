import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:notepadapp/repository/auth_repo.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final authrepo = AuthRepo();
  bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    log("${emailRegex.hasMatch(email)}");
    return emailRegex.hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SignUP Screen")),
      body: Column(
        children: [
          TextField(
            controller: emailController,
            decoration: InputDecoration(label: Text("Email")),
          ),
          TextField(
            controller: passwordController,
            decoration: InputDecoration(label: Text("Password")),
          ),

          TextButton(
            onPressed: () async {
              if (!isValidEmail(emailController.text.trim())) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Enter valid email")));
                return;
              }

              if (emailController.text.isEmpty ||
                  passwordController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Enter Email or password")),
                );
              } else {
                try {
                  String name = "qwery";

                  String result = await authrepo.registerUser(
                    email: emailController.text,
                    password: passwordController.text,
                  );
                  if (result == "success") {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("User registered successfully")),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("User failed successfully")),
                    );
                  }
                } catch (e) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(e.toString())));
                }
              }
            },
            child: Text("SignUP"),
          ),
        ],
      ),
    );
  }
}

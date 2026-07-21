import 'package:flutter/material.dart';
import 'package:planner_app/views/auth/auth_page.dart';
import 'package:planner_app/views/auth/forgetpass.dart';
import 'package:planner_app/views/auth/incorrectpass.dart';

import 'package:planner_app/views/finance.dart';
import 'package:planner_app/views/health.dart';
import 'package:planner_app/views/home.dart';
import 'package:planner_app/views/planner.dart';
import 'package:planner_app/views/profile.dart';
import 'package:flutter/material.dart';

import 'package:planner_app/views/auth/auth_page.dart';



void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {

  const MyApp({
    super.key,
  });


  @override
  Widget build(BuildContext context) {


    return MaterialApp(

      debugShowCheckedModeBanner: false,


      initialRoute: "/auth",


      routes: {
        "/home": (context) => const Dashboard(),

        "/auth": (context) => const AuthPage(),


        "/forgot-password": (context) =>
            const ForgotPasswordPage(),


        "/forgot-password-sent": (context) =>
            const ForgotPasswordSentPage(),


      },


    );


  }

}